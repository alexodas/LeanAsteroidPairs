module

public import AsteroidPairs.AffineTidalBenchmark

public section

/-!
# M001: time-dependent linear differential-tide benchmark

R030 establishes a local coherent motion under a spatially affine tidal
field with *fixed* bounded linear part and continuous time offset.
R030's final PR #15 head passed Actions #78 and merged into main at
439552f4; R031 passed full Lean 4.35 compilation in Actions #79
on its original source commit and #81 after PR #16 was retargeted to main.
R031 is compiled-only, not individually Comparator-selected.
R031's final PR #16 commit passed CI #82, merged into main at
f61b2bb3, and postmerge CI #83 passed. R032 restricts the class to symmetric, trace-free matrix histories,
with bilinear reciprocity and a nonzero example (Lean #85; merged main #87).
Proposed R033 supplies an inverse-cube point-source tidal matrix template,
not yet a proven Fréchet derivative or observed force (CI pending).
R031 instead considers a genuinely **time-dependent** family
`A : ℝ → (Vec3 →L[ℝ] Vec3)` and a purely linear differential tide

  `p.tidal t q = A t q`.

The time-dependent family A is assumed continuous in the operator-norm
topology; no separate time-uniform Lipschitz constant is supplied.
Continuity implies that the finite operator norms `‖A t‖` are locally
bounded by `‖A t₀‖ + 1` near each epoch `t₀`. This bound, together with
the continuity of evaluation at each fixed q, discharges the force
hypotheses of R029 and constructs an actual noncolliding local
`RelativeMotion` with the exact external-torque derivative.

Unlike the arbitrary offset in R030, a linear tide automatically has
`p.tidal t 0 = 0`, a necessary zero-separation property of a
differential gravitational tidal acceleration. This is still merely a
**linearized mathematical benchmark**: an arbitrary continuous family
of operators need not be symmetric, trace-free, derived from a
gravitational potential, or consistent with ephemerides.

All norms of A are in the inherited Lean Cartesian/Pi-space operator
norm, not an automatically calibrated physical Euclidean L² norm.
Continuous time-only non-gravitational histories remain assumed for
the general model theorem. No numerical force or torque bound,
observational admissibility-family certificate, common time window
over uncertain models, global continuation or historical asteroid
encounter is claimed.
-/

open Matrix
open scoped NNReal Topology

namespace AsteroidPairs

/-- A differential tide that is linear in the relative separation
vanishes when the separation vanishes, for every epoch. This property
does not by itself make a linear operator a physically valid
gravitational tidal tensor. -/
theorem RelativeModel.linearTide_zero
    (p : RelativeModel) (A : ℝ → Vec3 →L[ℝ] Vec3)
    (htidal : ∀ t q, p.tidal t q = A t q) (t : ℝ) :
    p.tidal t (0 : Vec3) = 0 := by
  simpa only [htidal t 0] using (map_zero (A t))

/-- R031: global continuity of a time-dependent family of bounded
linear operators yields the **local uniform** spatial Lipschitz
envelope needed by R029, without requiring a supplied spatial
Lipschitz constant.

At the given epoch, the proof selects a time neighborhood on which
`‖A t‖ < ‖A t₀‖ + 1`; on that neighborhood, all linear tide maps
share the Lipschitz constant `‖A t₀‖ + 1`. Continuity of each
evaluated tide `t ↦ A t q` is derived from operator-norm continuity.
The resulting local motion is an existing R016-compatible
noncolliding physical ODE solution with the exact external-torque
angular-momentum derivative.

No bound uniform over multiple uncertain operator histories, no
observational force validation, and no global existence is asserted. -/
theorem RelativeModel.exists_local_motion_with_torque_of_continuous_linear_tide
    (p : RelativeModel) (A : ℝ → Vec3 →L[ℝ] Vec3)
    (hA : Continuous A)
    (htidal : ∀ t q, p.tidal t q = A t q)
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
            (m.position t ⨯₃ A t (m.position t) +
              m.position t ⨯₃ (p.ngSecond t - p.ngFirst t)) t := by
  obtain ⟨positions, Kg, hpositions, hcertificate⟩ :=
    p.exists_local_motion_with_angularMomentum_of_forces q₀ v₀ hq₀
  let times : Set ℝ :=
    (fun t : ℝ => ‖A t‖) ⁻¹' Set.Iio (‖A t₀‖ + 1)
  let Kt : ℝ≥0 := ⟨‖A t₀‖ + 1, by positivity⟩
  have hnorm : Continuous (fun t : ℝ => ‖A t‖) :=
    continuous_norm.comp hA
  have htimes : times ∈ 𝓝 t₀ := by
    change ((fun t : ℝ => ‖A t‖) ⁻¹' Set.Iio (‖A t₀‖ + 1)) ∈ 𝓝 t₀
    exact hnorm.continuousAt.preimage_mem_nhds
      (Iio_mem_nhds (by linarith))
  have hspatial :
      ∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions := by
    intro t ht
    have hbound : ‖A t‖ < ‖A t₀‖ + 1 := by
      change ‖A t‖ < ‖A t₀‖ + 1 at ht
      exact ht
    have hALip : LipschitzWith Kt (A t) := by
      apply ContinuousLinearMap.lipschitzWith_of_opNorm_le
      change ‖A t‖ ≤ ‖A t₀‖ + 1
      exact le_of_lt hbound
    have heq : p.tidal t = fun q : Vec3 => A t q := by
      funext q
      exact htidal t q
    rw [heq]
    exact hALip.lipschitzOnWith
  have htime :
      ∀ q : Vec3, Continuous (fun t : ℝ => p.tidal t q) := by
    intro q
    have hEval : Continuous (fun t : ℝ => A t q) :=
      (ContinuousLinearMap.apply ℝ Vec3 q).continuous.comp hA
    have heq : (fun t : ℝ => p.tidal t q) =
        (fun t : ℝ => A t q) := by
      funext t
      exact htidal t q
    rw [heq]
    exact hEval
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    hcertificate t₀ times Kt htimes hspatial htime hngFirst hngSecond
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  simpa only [htidal t (m.position t)] using htorque t ht

/-- Explicitly inhabited mathematical family for R031, with unit
gravitational constant, positive unit masses, time-dependent linear
tide and zero non-gravitational accelerations. This is not a
planetary-ephemeris or realistic uncertainty-family model. -/
noncomputable def RelativeModel.timeDependentLinearTidalBenchmark
    (A : ℝ → Vec3 →L[ℝ] Vec3) : RelativeModel where
  gravitationalConstant := 1
  firstMass := 1
  secondMass := 1
  gravitationalConstant_nonneg := by norm_num
  firstMass_nonneg := by norm_num
  secondMass_nonneg := by norm_num
  tidal := fun t q => A t q
  ngFirst := fun _ => 0
  ngSecond := fun _ => 0

/-- The explicit positive-mass, zero-NG time-dependent linear tide
benchmark possesses a local noncolliding physical motion whose
angular-momentum derivative is exactly its linear tidal torque,
for every nonzero initial separation and continuous operator history.
This demonstrates mathematical nonemptiness only. -/
theorem RelativeModel.timeDependentLinearTidalBenchmark_exists_local_motion
    (A : ℝ → Vec3 →L[ℝ] Vec3)
    (hA : Continuous A) (q₀ v₀ : Vec3)
    (hq₀ : q₀ ≠ 0) (t₀ : ℝ) :
    ∃ (ε : ℝ), 0 < ε ∧
      ∃ (window : Set ℝ)
        (m : RelativeMotion (RelativeModel.timeDependentLinearTidalBenchmark A) window),
        t₀ ∈ window ∧
        window ∈ 𝓝 t₀ ∧
        window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
        m.position t₀ = q₀ ∧
        m.velocity t₀ = v₀ ∧
        ∀ t ∈ window,
          HasDerivAt (relativeAngularMomentum m.position m.velocity)
            (m.position t ⨯₃ A t (m.position t)) t := by
  let p : RelativeModel :=
    RelativeModel.timeDependentLinearTidalBenchmark A
  have hshape : ∀ t q, p.tidal t q = A t q := by
    intro t q
    rfl
  have hfirst : Continuous p.ngFirst := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  have hsecond : Continuous p.ngSecond := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    p.exists_local_motion_with_torque_of_continuous_linear_tide
      A hA hshape hfirst hsecond q₀ v₀ hq₀ t₀
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  have hder := htorque t ht
  simpa only [p, RelativeModel.timeDependentLinearTidalBenchmark,
    Pi.zero_apply, sub_self, map_zero, add_zero] using hder

end AsteroidPairs
