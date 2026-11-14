module

public import AsteroidPairs.LocalMotionBridge

public section

/-!
# M001: an explicit affine spatial-tide benchmark with local physical motion

R029 constructs a coherent noncolliding local `RelativeMotion` and its
external angular-momentum torque derivative, conditional on a shared
spatial tidal Lipschitz envelope and time-continuous force histories.

R030 verifies those abstract tidal hypotheses for a concrete mathematical
**affine-in-position** force class:

  `p.tidal t q = A q + b t`

where `A : Vec3 →L[ℝ] Vec3` is a fixed bounded linear operator and
`b : ℝ → Vec3` is continuous. The spatial Lipschitz constant is the
finite operator norm `‖A‖` for the **Lean Cartesian / Pi-space norm**
(not automatically the physically Euclidean L² operator norm), with no
assumed tidal Lipschitz certificate.
Time continuity at each fixed Cartesian position follows from that of b.
Both time-only NG acceleration histories remain explicitly continuous.

The derived local motion has exactly the external torque
`q ⨯₃ A q + q ⨯₃ b t + q ⨯₃ (ngSecond t - ngFirst t)`.
A concrete mass-positive benchmark instance with zero NG terms is
defined below to demonstrate mathematical nonemptiness.
Both theorem declarations and the example compiled in GitHub Actions
run #77 (43574404975), and the final documentation-aligned PR #15
head passed run #78 (43575232070) before merge into main at 439552f4;
R030 is not individually Comparator-selected.

**Scientific boundary:** this is an illustrative affine-force class,
not a calibrated planetary tidal history. An arbitrary `A` and offset
`b` need not satisfy the physical constraints on genuine differential
gravitational tides. No observational uncertainty-family validation,
family-uniform existence time, numerical torque budget, global uniqueness,
continuation or specific asteroid encounter is inferred.
R031 also handles continuous time-dependent linear operator histories
with zero tide at zero separation; its local existence/torque theorem
passed Lean compilation in runs #79/#81, not a planetary force certificate.
Proposed R032 further imposes exact symmetric/trace-free Cartesian
tensor identities on time-dependent linear tides (CI pending).
-/

open Matrix
open scoped NNReal Topology

namespace AsteroidPairs

/-- Global spatial Lipschitz bound for an affine tide with a fixed bounded
linear spatial part. Translating by a time-dependent vector has no effect
on spatial differences. This bound does not rely on observed planetary
force data. -/
private theorem affineTide_lipschitzOnWith
    (A : Vec3 →L[ℝ] Vec3) (b : ℝ → Vec3)
    (t : ℝ) (positions : Set Vec3) :
    LipschitzOnWith (⟨‖A‖, norm_nonneg A⟩ : ℝ≥0)
      (fun q : Vec3 => A q + b t) positions := by
  let K : ℝ≥0 := ⟨‖A‖, norm_nonneg A⟩
  have hA : LipschitzWith K A := by
    apply ContinuousLinearMap.lipschitzWith_of_opNorm_le
    change ‖A‖ ≤ ‖A‖
    exact le_rfl
  have htranslated : LipschitzWith K (fun q : Vec3 => A q + b t) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    simpa only [dist_add_right] using hA.dist_le_mul x y
  exact htranslated.lipschitzOnWith

/-- R030: a single fixed continuous linear spatial tidal operator and
a continuous additive history discharge the spatial and time-continuity
tidal assumptions of R029 and yield a **constructed local physical
motion** with the exact angular-momentum torque identity.

No external trajectory, preexisting `IsPicardLindelof` certificate,
tidal spatial Lipschitz envelope, or all-position tidal time-continuity
certificate is assumed. The two time-only NG histories must still be
continuous. The operator `A` and the offset history b are mathematical
inputs, not calibrated gravitational forces. -/
theorem RelativeModel.exists_local_motion_with_torque_of_affine_tide
    (p : RelativeModel) (A : Vec3 →L[ℝ] Vec3) (b : ℝ → Vec3)
    (hb : Continuous b)
    (htidal : ∀ t q, p.tidal t q = A q + b t)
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
            (m.position t ⨯₃ A (m.position t) +
              m.position t ⨯₃ b t +
              m.position t ⨯₃ (p.ngSecond t - p.ngFirst t)) t := by
  obtain ⟨positions, Kg, hpositions, hcertificate⟩ :=
    p.exists_local_motion_with_angularMomentum_of_forces q₀ v₀ hq₀
  let Kt : ℝ≥0 := ⟨‖A‖, norm_nonneg A⟩
  have hspatial :
      ∀ t ∈ (Set.univ : Set ℝ),
        LipschitzOnWith Kt (p.tidal t) positions := by
    intro t _ht
    have heq : p.tidal t = fun q : Vec3 => A q + b t := by
      funext q
      exact htidal t q
    rw [heq]
    exact affineTide_lipschitzOnWith A b t positions
  have htime :
      ∀ q : Vec3, Continuous (fun t : ℝ => p.tidal t q) := by
    intro q
    have heq : (fun t : ℝ => p.tidal t q) =
        (fun t : ℝ => A q + b t) := by
      funext t
      exact htidal t q
    rw [heq]
    exact continuous_const.add hb
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    hcertificate t₀ Set.univ Kt Filter.univ_mem hspatial htime
      hngFirst hngSecond
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  have hder := htorque t ht
  simpa only [htidal t (m.position t), map_add] using hder

/-- A concrete, mathematically inhabited member of the affine force
class: positive unit masses/gravitation, arbitrary bounded linear
spatial tide and continuous tidal offset, with zero NG histories.

This is a toy benchmark, not an observational or physically calibrated
model; the offset need not represent a realistic differential tide. -/
noncomputable def RelativeModel.affineTidalBenchmark
    (A : Vec3 →L[ℝ] Vec3) (b : ℝ → Vec3) : RelativeModel where
  gravitationalConstant := 1
  firstMass := 1
  secondMass := 1
  gravitationalConstant_nonneg := by norm_num
  firstMass_nonneg := by norm_num
  secondMass_nonneg := by norm_num
  tidal := fun t q => A q + b t
  ngFirst := fun _ => 0
  ngSecond := fun _ => 0

/-- Mathematical non-vacuity of R030's affine benchmark: for any
noncolliding initial separation and continuous time-offset history,
the explicit model has a local structured solution with an exact
torque derivative (its two NG histories are identically zero).

This proves neither the physical admissibility of the affine field nor
the existence of a trajectory for observed asteroid uncertainties. -/
theorem RelativeModel.affineTidalBenchmark_exists_local_motion
    (A : Vec3 →L[ℝ] Vec3) (b : ℝ → Vec3)
    (hb : Continuous b) (q₀ v₀ : Vec3)
    (hq₀ : q₀ ≠ 0) (t₀ : ℝ) :
    ∃ (ε : ℝ), 0 < ε ∧
      ∃ (window : Set ℝ)
        (m : RelativeMotion (RelativeModel.affineTidalBenchmark A b) window),
        t₀ ∈ window ∧
        window ∈ 𝓝 t₀ ∧
        window ⊆ Set.Ioo (t₀ - ε) (t₀ + ε) ∧
        m.position t₀ = q₀ ∧
        m.velocity t₀ = v₀ ∧
        ∀ t ∈ window,
          HasDerivAt (relativeAngularMomentum m.position m.velocity)
            (m.position t ⨯₃ A (m.position t) +
              m.position t ⨯₃ b t) t := by
  let p : RelativeModel := RelativeModel.affineTidalBenchmark A b
  have hshape : ∀ t q, p.tidal t q = A q + b t := by
    intro t q
    rfl
  have hfirst : Continuous p.ngFirst := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  have hsecond : Continuous p.ngSecond := by
    change Continuous (fun _ : ℝ => (0 : Vec3))
    exact continuous_const
  obtain ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, htorque⟩ :=
    p.exists_local_motion_with_torque_of_affine_tide A b hb hshape
      hfirst hsecond q₀ v₀ hq₀ t₀
  refine ⟨ε, hε, window, m, hmem, hwindow, hsubset, hpos, hvel, ?_⟩
  intro t ht
  have hder := htorque t ht
  simpa only [p, RelativeModel.affineTidalBenchmark, Pi.zero_apply,
    sub_self, map_zero, add_zero] using hder

end AsteroidPairs
