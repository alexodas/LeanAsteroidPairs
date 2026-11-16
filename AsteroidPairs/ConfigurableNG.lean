module

public import AsteroidPairs.FinitePointSourceTide

public section

/-!
# R050: configurable vector non-gravitational forces and omitted-force budgets

The relative model already supports separate time-dependent vector
non-gravitational (NG) accelerations for each body. This module adds an
explicit selection interface: each modeled acceleration can be enabled
(`some history`) or set to the zero *modeled* history (`none`).
Distinct omitted/residual histories record what this selection does
**not** represent. Choosing `none` therefore does not assert that the
actual physical force is zero.

R050 proves that assumed Euclidean per-body bounds on the omitted
accelerations imply a bound on both the missing relative acceleration
and its physical Euclidean torque, with no supremum/Euclidean norm
conversion penalty. A separate exact identity relates the selected
and full `RelativeModel.acceleration` fields, and continuity results
supply the temporal NG hypotheses needed by the existing local ODE
framework.

This is a mathematical model/decomposition, not a calibration of an
asteroid's NG forces, the observational uncertainty region, a uniform
bound over a family of force histories, or a historical encounter.
-/

open Matrix
open scoped NNReal Topology

namespace AsteroidPairs

/-- Selected NG histories are optional for each body independently.
Omitted histories are *explicit residual inputs* and are never
silently identified with zero. The selected/omitted decomposition is
conditional modeling data, not a physical inference. -/
structure NonGravitationalConfiguration where
  firstSelected : Option (ℝ → Vec3)
  secondSelected : Option (ℝ → Vec3)
  firstOmitted : ℝ → Vec3
  secondOmitted : ℝ → Vec3

/-- A disabled history contributes the zero *modeled* acceleration. -/
noncomputable def NonGravitationalConfiguration.selectedHistory
    (choice : Option (ℝ → Vec3)) (t : ℝ) : Vec3 :=
  match choice with
  | none => 0
  | some history => history t

@[simp] theorem NonGravitationalConfiguration.selectedHistory_none (t : ℝ) :
    NonGravitationalConfiguration.selectedHistory none t = 0 := by
  rfl

@[simp] theorem NonGravitationalConfiguration.selectedHistory_some
    (f : ℝ → Vec3) (t : ℝ) :
    NonGravitationalConfiguration.selectedHistory (some f) t = f t := by
  rfl

/-- Temporal continuity of any selected history follows from continuity
of the enabled history; a disabled history is constant zero. -/
theorem NonGravitationalConfiguration.selectedHistory_continuous
    (choice : Option (ℝ → Vec3))
    (h : ∀ f, choice = some f → Continuous f) :
    Continuous (fun t : ℝ =>
      NonGravitationalConfiguration.selectedHistory choice t) := by
  cases choice with
  | none =>
      simpa only [NonGravitationalConfiguration.selectedHistory_none] using
        (continuous_const : Continuous (fun _ : ℝ => (0 : Vec3)))
  | some f =>
      simpa only [NonGravitationalConfiguration.selectedHistory_some] using
        (h f rfl)

/-- Modeled NG acceleration of the first body. -/
noncomputable def NonGravitationalConfiguration.selectedFirst
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  NonGravitationalConfiguration.selectedHistory c.firstSelected t

/-- Modeled NG acceleration of the second body. -/
noncomputable def NonGravitationalConfiguration.selectedSecond
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  NonGravitationalConfiguration.selectedHistory c.secondSelected t

/-- A symbolic full NG acceleration: selected part plus explicit
omitted residual, for the first body. -/
noncomputable def NonGravitationalConfiguration.fullFirst
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  c.selectedFirst t + c.firstOmitted t

/-- A symbolic full NG acceleration: selected part plus explicit
omitted residual, for the second body. -/
noncomputable def NonGravitationalConfiguration.fullSecond
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  c.selectedSecond t + c.secondOmitted t

/-- Differential NG acceleration used by the selected relative model. -/
noncomputable def NonGravitationalConfiguration.selectedRelative
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  c.selectedSecond t - c.selectedFirst t

/-- Differential NG acceleration including the omitted residual. -/
noncomputable def NonGravitationalConfiguration.fullRelative
    (c : NonGravitationalConfiguration) (t : ℝ) : Vec3 :=
  c.fullSecond t - c.fullFirst t

/-- Preserve gravity, masses, and tides while selecting the modeled
NG histories. -/
noncomputable def NonGravitationalConfiguration.selectedModel
    (c : NonGravitationalConfiguration) (p : RelativeModel) : RelativeModel :=
  { p with ngFirst := c.selectedFirst, ngSecond := c.selectedSecond }

/-- Public projection equation for the selected model's unchanged
tidal force. Consumers must not depend on unfolding imported model
definitions across Lean 4 module boundaries. -/
theorem NonGravitationalConfiguration.selectedModel_tidal
    (c : NonGravitationalConfiguration) (p : RelativeModel) :
    (c.selectedModel p).tidal = p.tidal := by
  rfl

/-- Public projection equation for the selected first NG history. -/
theorem NonGravitationalConfiguration.selectedModel_ngFirst
    (c : NonGravitationalConfiguration) (p : RelativeModel) :
    (c.selectedModel p).ngFirst = c.selectedFirst := by
  rfl

/-- Public projection equation for the selected second NG history. -/
theorem NonGravitationalConfiguration.selectedModel_ngSecond
    (c : NonGravitationalConfiguration) (p : RelativeModel) :
    (c.selectedModel p).ngSecond = c.selectedSecond := by
  rfl

/-- Preserve gravity, masses, and tides while including the explicit
omitted NG histories in the mathematical acceleration model. -/
noncomputable def NonGravitationalConfiguration.fullModel
    (c : NonGravitationalConfiguration) (p : RelativeModel) : RelativeModel :=
  { p with ngFirst := c.fullFirst, ngSecond := c.fullSecond }

/-- Turning off both selected NG histories gives zero selected
differential NG acceleration. It says nothing about the residual. -/
theorem NonGravitationalConfiguration.selectedRelative_zero_of_none
    (c : NonGravitationalConfiguration)
    (hfirst : c.firstSelected = none)
    (hsecond : c.secondSelected = none) (t : ℝ) :
    c.selectedRelative t = 0 := by
  simp [NonGravitationalConfiguration.selectedRelative,
    NonGravitationalConfiguration.selectedFirst,
    NonGravitationalConfiguration.selectedSecond,
    hfirst, hsecond]

/-- The difference between symbolic full and selected differential
NG accelerations is *exactly* the differential omitted history. -/
theorem NonGravitationalConfiguration.fullRelative_sub_selectedRelative
    (c : NonGravitationalConfiguration) (t : ℝ) :
    c.fullRelative t - c.selectedRelative t =
      c.secondOmitted t - c.firstOmitted t := by
  simp only [NonGravitationalConfiguration.fullRelative,
    NonGravitationalConfiguration.selectedRelative,
    NonGravitationalConfiguration.fullFirst,
    NonGravitationalConfiguration.fullSecond]
  abel

/-- The exact relative acceleration equation changes only by the
omitted differential NG field; Newtonian and tidal terms are intact. -/
theorem NonGravitationalConfiguration.fullModel_acceleration_eq
    (c : NonGravitationalConfiguration) (p : RelativeModel)
    (t : ℝ) (s : RelativeState) :
    (c.fullModel p).acceleration t s =
      (c.selectedModel p).acceleration t s +
        (c.secondOmitted t - c.firstOmitted t) := by
  have hcentral :
      (c.fullModel p).centralAcceleration s =
        (c.selectedModel p).centralAcceleration s := by
    rw [RelativeModel.centralAcceleration_eq_formula,
      RelativeModel.centralAcceleration_eq_formula]
    rfl
  simp only [RelativeModel.acceleration_eq_components]
  rw [hcentral]
  change
    (c.selectedModel p).centralAcceleration s + p.tidal t s.separation +
      ((c.selectedSecond t + c.secondOmitted t) -
        (c.selectedFirst t + c.firstOmitted t)) =
    ((c.selectedModel p).centralAcceleration s + p.tidal t s.separation +
      (c.selectedSecond t - c.selectedFirst t)) +
      (c.secondOmitted t - c.firstOmitted t)
  abel

/-- Continuous enabled histories and continuous omitted histories
give temporal continuity of both full NG components of the model.
This supplies the NG part (but not the tidal part) of R027's premises. -/
theorem NonGravitationalConfiguration.fullModel_ng_continuous
    (c : NonGravitationalConfiguration) (p : RelativeModel)
    (hfirst : ∀ f, c.firstSelected = some f → Continuous f)
    (hsecond : ∀ f, c.secondSelected = some f → Continuous f)
    (homittedFirst : Continuous c.firstOmitted)
    (homittedSecond : Continuous c.secondOmitted) :
    Continuous (c.fullModel p).ngFirst ∧
      Continuous (c.fullModel p).ngSecond := by
  have hf : Continuous c.selectedFirst := by
    exact NonGravitationalConfiguration.selectedHistory_continuous
      c.firstSelected hfirst
  have hs : Continuous c.selectedSecond := by
    exact NonGravitationalConfiguration.selectedHistory_continuous
      c.secondSelected hsecond
  constructor
  · change Continuous (fun t => c.selectedFirst t + c.firstOmitted t)
    exact hf.add homittedFirst
  · change Continuous (fun t => c.selectedSecond t + c.secondOmitted t)
    exact hs.add homittedSecond

/-- R050: per-body Euclidean bounds on the omitted NG accelerations
control the exact difference between full and selected relative NG
accelerations and the associated omitted torque.

The physical Euclidean L² norm is used consistently. The bounds are
*assumed* for a chosen time window, rather than inferred from measured
asteroid accelerations. In particular disabling NG is only a modeling
choice: without a zero omitted-force certificate there is no claim that
the real NG force vanishes. -/
theorem NonGravitationalConfiguration.omitted_relative_and_torque_bounds
    (c : NonGravitationalConfiguration) (q : ℝ → Vec3)
    (window : Set ℝ) (Efirst Esecond : ℝ)
    (hfirst : ∀ t ∈ window,
      ‖toPhysicalVec3 (c.firstOmitted t)‖ ≤ Efirst)
    (hsecond : ∀ t ∈ window,
      ‖toPhysicalVec3 (c.secondOmitted t)‖ ≤ Esecond) :
    ∀ t ∈ window,
      ‖toPhysicalVec3 (c.fullRelative t - c.selectedRelative t)‖ ≤
        Efirst + Esecond ∧
      ‖toPhysicalVec3
        (q t ⨯₃ (c.fullRelative t - c.selectedRelative t))‖ ≤
        ‖toPhysicalVec3 (q t)‖ * (Efirst + Esecond) := by
  intro t ht
  have hdiff := c.fullRelative_sub_selectedRelative t
  have hphysical :
      toPhysicalVec3 (c.secondOmitted t - c.firstOmitted t) =
        toPhysicalVec3 (c.secondOmitted t) -
          toPhysicalVec3 (c.firstOmitted t) := by
    simpa only [toPhysicalVec3_eq_continuousLinearEquiv] using
      (((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm).map_sub
        (c.secondOmitted t) (c.firstOmitted t))
  have hbound :
      ‖toPhysicalVec3 (c.fullRelative t - c.selectedRelative t)‖ ≤
        Efirst + Esecond := by
    calc
      ‖toPhysicalVec3 (c.fullRelative t - c.selectedRelative t)‖ =
          ‖toPhysicalVec3 (c.secondOmitted t - c.firstOmitted t)‖ := by
            rw [hdiff]
      _ = ‖toPhysicalVec3 (c.secondOmitted t) -
            toPhysicalVec3 (c.firstOmitted t)‖ := by
              rw [hphysical]
      _ ≤ ‖toPhysicalVec3 (c.secondOmitted t)‖ +
            ‖toPhysicalVec3 (c.firstOmitted t)‖ :=
              norm_sub_le _ _
      _ ≤ Esecond + Efirst :=
        add_le_add (hsecond t ht) (hfirst t ht)
      _ = Efirst + Esecond := add_comm _ _
  refine ⟨hbound, ?_⟩
  calc
    ‖toPhysicalVec3
      (q t ⨯₃ (c.fullRelative t - c.selectedRelative t))‖ ≤
        ‖toPhysicalVec3 (q t)‖ *
          ‖toPhysicalVec3 (c.fullRelative t - c.selectedRelative t)‖ := by
            have hconversion (u : Vec3) :
                toPhysicalVec3 u = WithLp.toLp 2 u := by
              rw [toPhysicalVec3_eq_continuousLinearEquiv]
              rfl
            have hcross :=
              euclidean_cross_norm_le
                (toPhysicalVec3 (q t))
                (toPhysicalVec3 (c.fullRelative t - c.selectedRelative t))
            simp only [ofLp_toPhysicalVec3] at hcross
            rw [hconversion]
            exact hcross
    _ ≤ ‖toPhysicalVec3 (q t)‖ * (Efirst + Esecond) :=
      mul_le_mul_of_nonneg_left hbound (norm_nonneg _)

end AsteroidPairs
