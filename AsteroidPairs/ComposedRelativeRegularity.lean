module

public import AsteroidPairs.CertifiedSourceLipschitz

public section

/-!
# R056 — Compositional spatial regularity of the complete relative acceleration

R053–R055 control exact external Newtonian differential tides. The full
relative model also has mutual central Newtonian gravity and two selected,
time-only non-gravitational histories. On a noncolliding position domain,
the full acceleration is spatially Lipschitz whenever the central field
and the external tide have spatial Lipschitz certificates. The NG
difference is a *constant in position* at each fixed time, so it adds
no spatial Lipschitz coefficient.

The central-force coefficient, external-force certificate, and their
time-window uniformity are **premises** here. This theorem does not
derive a common ODE lifespan or bounds on omitted physical forces.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- A total position-only central field, assigning a mathematical zero
at collision solely so that `LipschitzOnWith` can be applied on a set.
The theorem never uses the artificial branch on its safe domain. -/
noncomputable def RelativeModel.centralAtPosition
    (p : RelativeModel) (q : Vec3) : Vec3 :=
  if h : q ≠ 0 then
    p.centralAcceleration {
      separation := q
      velocity := 0
      separation_ne_zero := h
    }
  else 0

/-- The actual full selected-model acceleration as a position-only
field at fixed time, extended by zero *only* at the singular origin. -/
noncomputable def RelativeModel.accelerationAtPosition
    (p : RelativeModel) (t : ℝ) (q : Vec3) : Vec3 :=
  if h : q ≠ 0 then
    p.acceleration t {
      separation := q
      velocity := 0
      separation_ne_zero := h
    }
  else 0

/-- The exact force decomposition holds everywhere away from collision.
The selected NG contribution is time-dependent but position-independent. -/
theorem RelativeModel.accelerationAtPosition_eq_components
    (p : RelativeModel) (t : ℝ) (q : Vec3) (hq : q ≠ 0) :
    p.accelerationAtPosition t q =
      p.centralAtPosition q + p.tidal t q +
        (p.ngSecond t - p.ngFirst t) := by
  simp only [RelativeModel.accelerationAtPosition,
    RelativeModel.centralAtPosition, dite_eq_left hq,
    RelativeModel.acceleration_eq_components]

/-- R056: sum the central and exact tidal Lipschitz coefficients for
the complete relative acceleration at each fixed time. The selected
time-only NG acceleration makes **no** spatial contribution. -/
theorem RelativeModel.full_acceleration_spatial_lipschitz_of_components
    (p : RelativeModel) (t : ℝ) (positions : Set Vec3)
    (Kcentral Ktidal : ℝ≥0)
    (hnoncollision : ∀ q ∈ positions, q ≠ 0)
    (hcentral : LipschitzOnWith Kcentral p.centralAtPosition positions)
    (htidal : LipschitzOnWith Ktidal (p.tidal t) positions) :
    LipschitzOnWith (Kcentral + Ktidal)
      (p.accelerationAtPosition t) positions := by
  have hsum := hcentral.add htidal
  apply LipschitzOnWith.of_dist_le_mul
  intro q hq r hr
  calc
    dist (p.accelerationAtPosition t q)
      (p.accelerationAtPosition t r) =
        dist (p.centralAtPosition q + p.tidal t q)
          (p.centralAtPosition r + p.tidal t r) := by
        rw [p.accelerationAtPosition_eq_components t q
          (hnoncollision q hq),
          p.accelerationAtPosition_eq_components t r
            (hnoncollision r hr)]
        rw [dist_add_right]
    _ ≤ ((Kcentral + Ktidal : ℝ≥0) : ℝ) * dist q r :=
      hsum.dist_le_mul q hq r hr

/-- The R056 composition applies directly to the exact selected
Newtonian/NG model of a *whole correlated scenario*, rather than to
arbitrarily recombined gravity, mass and NG inputs. R055 provides a
possible external-force premise with the coefficient `N • (L*M)`. -/
theorem CoupledRelativeScenario.selected_acceleration_spatial_lipschitz
    (s : CoupledRelativeScenario) (t : ℝ) (positions : Set Vec3)
    (Kcentral Kexternal : ℝ≥0)
    (hnoncollision : ∀ q ∈ positions, q ≠ 0)
    (hcentral : LipschitzOnWith Kcentral
      s.selectedModel.centralAtPosition positions)
    (hexternal : LipschitzOnWith Kexternal
      (NewtonianPointSource.finiteDifferentialAcceleration s.sources t)
      positions) :
    LipschitzOnWith (Kcentral + Kexternal)
      (s.selectedModel.accelerationAtPosition t) positions := by
  have htidal : LipschitzOnWith Kexternal
      (s.selectedModel.tidal t) positions := by
    simpa only [CoupledRelativeScenario.selectedModel,
      NonGravitationalConfiguration.selectedModel,
      CoupledRelativeScenario.baseModel] using hexternal
  exact s.selectedModel.full_acceleration_spatial_lipschitz_of_components
    t positions Kcentral Kexternal hnoncollision hcentral htidal

end AsteroidPairs
