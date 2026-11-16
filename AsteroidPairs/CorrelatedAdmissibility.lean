module

public import AsteroidPairs.ConfigurableNG
public import AsteroidPairs.AdmissibleMotion

public section

/-!
# R051: joint admissibility of correlated physical relative-motion scenarios

The older `RelativeAdmissibility` stores a separate set for each mass,
initial state, tidal history and non-gravitational history. Taking the
Cartesian product of these projections can allow combinations that were
never jointly allowed by the original correlated inputs.

This module instead records a *single coupled scenario*: the gravitational
constant, both masses, an initial position and velocity at one epoch,
the chosen finite list of exact moving Newtonian source histories, and
the R050 selected/omitted vector NG histories. The scenario constructs
both its selected and full relative-motion models from those inputs.
A set of whole scenarios can express arbitrary joint constraints without
silently recombining components across different scenarios.

R051 establishes an exact equivalence between universal statements over
the scenarios and universal statements over the induced joint
model/initial-state relation. The projection into the old component-wise
envelope is sound in the forward direction only: it is an
overapproximation, not an equivalence of correlated uncertainty families.

The source-history noncollision condition and nonzero initial asteroid
separation are explicit premises packaged in each scenario; they are not
derived from ephemerides. A set of scenarios may be empty. The set may
encode correlations but this development does not ingest covariance
matrices, construct validated confidence enclosures, prove a common ODE
existence window across a family, calculate force envelopes, or establish
any real-pair astronomical conclusion.
-/

open Matrix

namespace AsteroidPairs

/-- Joint mathematical input for one physical relative-motion problem.
All quantities below belong to the *same* scenario. The finite list of
Newtonian source histories is a deliberate choice of modeled gravitating
bodies, not a certificate that omitted planets have negligible effects.
The NG configuration records selected and omitted accelerations separately.

The two noncollision fields are assumed safety conditions at the reference
epoch, not observed or numerically validated certificates. -/
structure CoupledRelativeScenario where
  gravitationalConstant : ℝ
  firstMass : ℝ
  secondMass : ℝ
  gravitationalConstant_nonneg : 0 ≤ gravitationalConstant
  firstMass_nonneg : 0 ≤ firstMass
  secondMass_nonneg : 0 ≤ secondMass
  referenceTime : ℝ
  initialPhase : Vec3 × Vec3
  initialPosition_ne_zero : initialPhase.1 ≠ 0
  sources : List (ℝ → NewtonianPointSource)
  initialSourceNoncollision :
    ∀ source ∈ sources,
      (source referenceTime).displacement + initialPhase.1 ≠ 0
  nongravitational : NonGravitationalConfiguration

/-- The central mutual Newtonian model and finite exact differential
planetary tide before choosing the NG histories. -/
noncomputable def CoupledRelativeScenario.baseModel
    (s : CoupledRelativeScenario) : RelativeModel where
  gravitationalConstant := s.gravitationalConstant
  firstMass := s.firstMass
  secondMass := s.secondMass
  gravitationalConstant_nonneg := s.gravitationalConstant_nonneg
  firstMass_nonneg := s.firstMass_nonneg
  secondMass_nonneg := s.secondMass_nonneg
  tidal := NewtonianPointSource.finiteDifferentialAcceleration s.sources
  ngFirst := fun _ => 0
  ngSecond := fun _ => 0

/-- Model with selected NG contributions and no presumed physical
assertion that the omitted contributions vanish. -/
noncomputable def CoupledRelativeScenario.selectedModel
    (s : CoupledRelativeScenario) : RelativeModel :=
  s.nongravitational.selectedModel s.baseModel

/-- The exact external tide in a coupled scenario's base model
is its finite Newtonian point-source sum. This explicit public
equation avoids unfolding source-module definitions downstream. -/
theorem CoupledRelativeScenario.baseModel_tidal
    (s : CoupledRelativeScenario) :
    s.baseModel.tidal =
      NewtonianPointSource.finiteDifferentialAcceleration s.sources := by
  rfl

/-- The selected NG configuration preserves the scenario's exact
external Newtonian tidal field. -/
theorem CoupledRelativeScenario.selectedModel_tidal
    (s : CoupledRelativeScenario) :
    s.selectedModel.tidal =
      NewtonianPointSource.finiteDifferentialAcceleration s.sources := by
  change (s.nongravitational.selectedModel s.baseModel).tidal =
    NewtonianPointSource.finiteDifferentialAcceleration s.sources
  rw [NonGravitationalConfiguration.selectedModel_tidal]
  exact s.baseModel_tidal

/-- The selected model uses exactly the first chosen NG history. -/
theorem CoupledRelativeScenario.selectedModel_ngFirst
    (s : CoupledRelativeScenario) :
    s.selectedModel.ngFirst = s.nongravitational.selectedFirst := by
  change (s.nongravitational.selectedModel s.baseModel).ngFirst =
    s.nongravitational.selectedFirst
  exact s.nongravitational.selectedModel_ngFirst s.baseModel

/-- The selected model uses exactly the second chosen NG history. -/
theorem CoupledRelativeScenario.selectedModel_ngSecond
    (s : CoupledRelativeScenario) :
    s.selectedModel.ngSecond = s.nongravitational.selectedSecond := by
  change (s.nongravitational.selectedModel s.baseModel).ngSecond =
    s.nongravitational.selectedSecond
  exact s.nongravitational.selectedModel_ngSecond s.baseModel

/-- Model including all declared omitted NG residuals as symbolic
forces. No bound or physical calibration is implied by this definition. -/
noncomputable def CoupledRelativeScenario.fullModel
    (s : CoupledRelativeScenario) : RelativeModel :=
  s.nongravitational.fullModel s.baseModel

/-- R050's exact force-decomposition theorem applies to the two
dynamical models constructed from *the same* coupled scenario. -/
theorem CoupledRelativeScenario.full_acceleration_eq_selected_add_omission
    (s : CoupledRelativeScenario) (t : ℝ) (state : RelativeState) :
    s.fullModel.acceleration t state =
      s.selectedModel.acceleration t state +
        (s.nongravitational.secondOmitted t -
          s.nongravitational.firstOmitted t) := by
  exact s.nongravitational.fullModel_acceleration_eq s.baseModel t state

/-- A correlated uncertainty family is a set of *whole* scenarios.
Membership is the only authority to recombine physical parameters;
taking separate projections must not be mistaken for this relation. -/
structure CorrelatedRelativeAdmissibility where
  scenarios : Set CoupledRelativeScenario

/-- The exact joint relation between a physical model and the initial
position/velocity pair. This existential witness forces both pieces
to originate from one and the same admissible scenario. -/
def CorrelatedRelativeAdmissibility.AllowsJoint
    (a : CorrelatedRelativeAdmissibility)
    (p : RelativeModel) (initial : Vec3 × Vec3) : Prop :=
  ∃ s ∈ a.scenarios, s.fullModel = p ∧ s.initialPhase = initial

/-- R051: a universal statement over the *exact joint* model/initial
state relation is equivalent to the same property over all admissible
coupled scenarios. No independent choice of a model and an initial
state is introduced by this equivalence.

This does not prove that the family is nonempty, observationally
calibrated, or that any model admits a trajectory on a common window. -/
theorem CorrelatedRelativeAdmissibility.universal_on_joint_iff
    (a : CorrelatedRelativeAdmissibility)
    (P : RelativeModel → (Vec3 × Vec3) → Prop) :
    (∀ p initial, a.AllowsJoint p initial → P p initial) ↔
      (∀ s ∈ a.scenarios, P s.fullModel s.initialPhase) := by
  constructor
  · intro h s hs
    exact h s.fullModel s.initialPhase ⟨s, hs, rfl, rfl⟩
  · intro h p initial hjoint
    obtain ⟨s, hs, hp, hinit⟩ := hjoint
    simpa only [hp, hinit] using h s hs

/-- Forgetting the correlations produces the legacy component-wise
envelope. Every component is projected from a *full* model belonging to
a coupled scenario, but different projections can draw their witnesses
from different scenarios. The resulting product is not equivalent to
the exact joint relation above. -/
noncomputable def CorrelatedRelativeAdmissibility.toLegacyEnvelope
    (a : CorrelatedRelativeAdmissibility) : RelativeAdmissibility where
  gravitationalConstants :=
    {G | ∃ s ∈ a.scenarios, (s.fullModel).gravitationalConstant = G}
  firstMasses :=
    {m | ∃ s ∈ a.scenarios, (s.fullModel).firstMass = m}
  secondMasses :=
    {m | ∃ s ∈ a.scenarios, (s.fullModel).secondMass = m}
  initialData :=
    {initial | ∃ s ∈ a.scenarios, s.initialPhase = initial}
  tidalFields :=
    {field | ∃ s ∈ a.scenarios, (s.fullModel).tidal = field}
  firstNGFields :=
    {field | ∃ s ∈ a.scenarios, (s.fullModel).ngFirst = field}
  secondNGFields :=
    {field | ∃ s ∈ a.scenarios, (s.fullModel).ngSecond = field}

/-- Every admitted coupled scenario belongs to each matching legacy
component projection, and its initial phase belongs to the legacy
initial-data projection. This is one-way soundness; it does not assert
that an independently chosen combination of projected components is
a jointly admissible scenario. -/
theorem CorrelatedRelativeAdmissibility.scenario_mem_legacy_projections
    (a : CorrelatedRelativeAdmissibility)
    (s : CoupledRelativeScenario) (hs : s ∈ a.scenarios) :
    (s.fullModel).gravitationalConstant ∈
        a.toLegacyEnvelope.gravitationalConstants ∧
    (s.fullModel).firstMass ∈ a.toLegacyEnvelope.firstMasses ∧
    (s.fullModel).secondMass ∈ a.toLegacyEnvelope.secondMasses ∧
    s.initialPhase ∈ a.toLegacyEnvelope.initialData ∧
    (s.fullModel).tidal ∈ a.toLegacyEnvelope.tidalFields ∧
    (s.fullModel).ngFirst ∈ a.toLegacyEnvelope.firstNGFields ∧
    (s.fullModel).ngSecond ∈ a.toLegacyEnvelope.secondNGFields := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals exact ⟨s, hs, rfl⟩

/-- Two correlated choices can have both component values in their
separate projections without admitting their cross-combination.
This simple set-theoretic example explains why R051 keeps the joint
relation instead of equating it with the legacy projection product. -/
theorem CorrelatedRelativeAdmissibility.projections_can_mix_correlations :
    ∃ (coupled : Set (ℕ × ℕ)),
      (1, 2) ∉ coupled ∧
      (∃ x ∈ coupled, x.1 = 1) ∧
      (∃ x ∈ coupled, x.2 = 2) := by
  refine ⟨{((1 : ℕ), (1 : ℕ)), (2, 2)}, ?_, ?_, ?_⟩
  · simp
  · exact ⟨(1, 1), by simp, rfl⟩
  · exact ⟨(2, 2), by simp, rfl⟩

/-- Nonempty mathematical benchmark with positive mutual masses,
an initially separated pair, no selected external sources, and both
selected and omitted NG contributions identically zero. This is not
an observational uncertainty region or a nontrivial planetary model. -/
noncomputable def CoupledRelativeScenario.zeroExternalBenchmark :
    CoupledRelativeScenario where
  gravitationalConstant := 1
  firstMass := 1
  secondMass := 1
  gravitationalConstant_nonneg := by norm_num
  firstMass_nonneg := by norm_num
  secondMass_nonneg := by norm_num
  referenceTime := 0
  initialPhase := (![(1 : ℝ), 0, 0], 0)
  initialPosition_ne_zero := by
    intro h
    have h0 := congrArg (fun q : Vec3 => q 0) h
    norm_num at h0
  sources := []
  initialSourceNoncollision := by
    intro source hs
    cases hs
  nongravitational :=
    { firstSelected := none
      secondSelected := none
      firstOmitted := fun _ => 0
      secondOmitted := fun _ => 0 }

/-- An explicit mathematical singleton family shows that the correlated
scenario type is inhabited; it does not establish physical admissibility
for any real astronomical measurements. -/
theorem CorrelatedRelativeAdmissibility.zeroExternalBenchmark_nonempty :
    ({CoupledRelativeScenario.zeroExternalBenchmark} :
      Set CoupledRelativeScenario).Nonempty := by
  exact ⟨CoupledRelativeScenario.zeroExternalBenchmark, by simp⟩

end AsteroidPairs
