module

public import AsteroidPairs.CartesianRegularity
public import AsteroidPairs.LocalExistence

public section

/-!
# M001: local spatial regularity of the full time-dependent phase field

For each *fixed* time, the original Cartesian phase-space field is C¹
at noncolliding states provided the tidal acceleration is C¹ in the
relative position at that time. The Newtonian contribution is C¹ by
R020. In the current model the two non-gravitational accelerations are
functions of time only: their differential acceleration is constant as
a function of phase space, so no **spatial** regularity hypothesis is
required on them. The kinematic component (q,v) ↦ v is smooth.

On a neighborhood of a noncolliding phase-space point, the model's
totalized field agrees with a smooth expression without collision
branching. The C¹ theorem yields an existential local Lipschitz
constant in the *actual Cartesian phase-space norm*.

The R021 conclusion is pointwise in time. R022 subsequently transfers
a *common assumed* spatial tidal Lipschitz envelope to a time-uniform
spatial bound on the full phase field, and gives a separate time-
continuity theorem at a fixed noncolliding state. R023 subsequently
proves joint continuity under explicit force assumptions; R024
establishes a local norm bound under the same conditions. R025 supplies
a shared cylinder; proposed R026 constructs the full conditional
Picard–Lindelöf premises under stronger temporal force continuity.
Observational validation remains open.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- A smooth expression for the nonsingular relative phase field.
The extension at collision is used only for local comparison and is
not asserted to be a physical acceleration there. -/
noncomputable def RelativeModel.regularPhaseField (p : RelativeModel)
    (t : ℝ) (x : RelativePhase) : RelativePhase :=
  (x.2, p.cartesianNewtonianField x.1 +
    p.tidal t x.1 + (p.ngSecond t - p.ngFirst t))

/-- Expose the nonsingular field formula to downstream time-regularity
lemmas without unfolding an imported definition. -/
theorem RelativeModel.regularPhaseField_eq
    (p : RelativeModel) (t : ℝ) (x : RelativePhase) :
    p.regularPhaseField t x =
      (x.2, p.cartesianNewtonianField x.1 +
        p.tidal t x.1 + (p.ngSecond t - p.ngFirst t)) := by
  rfl

/-- The field used for R018 agrees with the nonsingular smooth
expression at every phase-space state with nonzero separation. -/
theorem RelativeModel.phaseRHS_eq_regularPhaseField_of_ne
    (p : RelativeModel) (t : ℝ) (x : RelativePhase)
    (hsep : x.1 ≠ 0) :
    p.phaseRHS t x = p.regularPhaseField t x := by
  rw [p.phaseRHS_of_noncollision t x hsep]
  rw [RelativeModel.regularPhaseField]
  simp only [p.acceleration_eq_components,
    p.centralAcceleration_eq_cartesianNewtonianField]

/-- The nonsingular phase field is C¹ at fixed time when the tidal
contribution is C¹ in its position argument. No spatial assumption is
placed on the time-only NG histories. -/
theorem RelativeModel.regularPhaseField_contDiffAt
    (p : RelativeModel) (t : ℝ) (x : RelativePhase)
    (hsep : x.1 ≠ 0)
    (htidal : ContDiffAt ℝ 1 (p.tidal t) x.1) :
    ContDiffAt ℝ 1 (p.regularPhaseField t) x := by
  have hnewton : ContDiffAt ℝ 1
      (fun y : RelativePhase => p.cartesianNewtonianField y.1) x :=
    (p.cartesianNewtonianField_contDiffAt x.1 hsep).comp x contDiffAt_fst
  have htide : ContDiffAt ℝ 1
      (fun y : RelativePhase => p.tidal t y.1) x :=
    htidal.comp x contDiffAt_fst
  have hsmooth : ContDiffAt ℝ 1
      (fun y : RelativePhase =>
        (y.2, p.cartesianNewtonianField y.1 +
          p.tidal t y.1 + (p.ngSecond t - p.ngFirst t))) x :=
    contDiffAt_snd.prodMk ((hnewton.add htide).add contDiffAt_const)
  change ContDiffAt ℝ 1
    (fun y : RelativePhase =>
      (y.2, p.cartesianNewtonianField y.1 +
        p.tidal t y.1 + (p.ngSecond t - p.ngFirst t))) x
  exact hsmooth

/-- Near a noncolliding state the original phase field is C¹, even
though its auxiliary extension at collision need not be regular.
The equality on a neighborhood is obtained from continuity of the
position projection and nonzero initial separation. -/
theorem RelativeModel.phaseRHS_contDiffAt_of_tidal
    (p : RelativeModel) (t : ℝ) (x : RelativePhase)
    (hsep : x.1 ≠ 0)
    (htidal : ContDiffAt ℝ 1 (p.tidal t) x.1) :
    ContDiffAt ℝ 1 (p.phaseRHS t) x := by
  have hnear : ∀ᶠ y : RelativePhase in 𝓝 x, y.1 ≠ 0 :=
    (continuousAt_fst : ContinuousAt
      (fun y : RelativePhase => y.1) x).eventually_ne hsep
  have heq : p.phaseRHS t =ᶠ[𝓝 x] p.regularPhaseField t :=
    hnear.mono (fun y hy => p.phaseRHS_eq_regularPhaseField_of_ne t y hy)
  exact (p.regularPhaseField_contDiffAt t x hsep htidal).congr_of_eventuallyEq heq

/-- R021: the **complete Cartesian phase field** is locally Lipschitz
in phase variables at every noncolliding state, for each fixed time,
as soon as the position-dependent tidal term is C¹ there.

The Newtonian part is proved regular by R020, and the time-only NG
terms contribute no phase-space dependence. This does *not* imply
uniform Lipschitz constants across a time interval or the complete
Picard–Lindelöf assumptions required by R018. -/
theorem RelativeModel.phaseRHS_exists_lipschitzOnWith_of_tidal
    (p : RelativeModel) (t : ℝ) (x : RelativePhase)
    (hsep : x.1 ≠ 0)
    (htidal : ContDiffAt ℝ 1 (p.tidal t) x.1) :
    ∃ (K : ℝ≥0) (s : Set RelativePhase), s ∈ 𝓝 x ∧
      LipschitzOnWith K (p.phaseRHS t) s := by
  exact (p.phaseRHS_contDiffAt_of_tidal t x hsep htidal).exists_lipschitzOnWith

end AsteroidPairs
