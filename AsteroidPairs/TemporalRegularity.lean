module

public import AsteroidPairs.PhaseRegularity

public section

/-!
# M001: time-continuity and time-uniform spatial Lipschitz transfer

The genuine phase RHS is continuous at a noncolliding state under
continuity-in-time of the position-evaluated tide and both NG histories.
R020 provides a Newtonian Lipschitz constant on a common collision-free
position neighborhood. A single spatial Lipschitz envelope for the
tidal force across a specified time set gives the full phase-space RHS
a uniform spatial Lipschitz constant on one neighborhood over that set.
The NG histories are time-only and disappear from spatial differences.

The tidal envelope is an explicit assumption, not a theorem about
observed perturbations. These theorems alone do not prove joint continuity, but R023 subsequently
derives it conditionally; R024 establishes a conditional local norm
bound, and R025 puts both estimates on one cylinder. R026 constructs a conditional full IsPicardLindelof certificate given
stronger temporal continuity of all position-evaluated tidal histories.
The real physical force assumptions, global motion and real-pair
certificates remain open. R028 proves local uniqueness of classical noncolliding solutions
under the R022 spatial envelope (Lean run #70). R030 derives an explicit time-uniform spatial tide bound `‖A‖` for a
fixed bounded linear operator plus continuous time-only offset,
using the Cartesian/Pi-space operator norm (Lean run #77).
R031 derives a local time-uniform Lipschitz bound from continuity
of the norm of time-dependent linear tidal operators rather than
assuming such a bound (Lean runs #79/#81).
R032 proves symmetric/trace-free tensor conditions within the
same local operator-norm regularity framework (Lean #85), not observational bounds.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- Time-continuity of the physical phase field at a fixed noncolliding
phase state, given explicit time-continuity of both force histories. -/
theorem RelativeModel.phaseRHS_continuousAt_time_of_forces
    (p : RelativeModel) (t₀ : ℝ) (x : RelativePhase)
    (hsep : x.1 ≠ 0)
    (htidal : ContinuousAt (fun t : ℝ => p.tidal t x.1) t₀)
    (hngFirst : ContinuousAt p.ngFirst t₀)
    (hngSecond : ContinuousAt p.ngSecond t₀) :
    ContinuousAt (fun t : ℝ => p.phaseRHS t x) t₀ := by
  have hregular : ContinuousAt (fun t : ℝ =>
      (x.2, p.cartesianNewtonianField x.1 +
        p.tidal t x.1 + (p.ngSecond t - p.ngFirst t))) t₀ :=
    continuousAt_const.prodMk
      ((continuousAt_const.add htidal).add (hngSecond.sub hngFirst))
  have hformula :
      (fun t : ℝ => p.phaseRHS t x) =
      (fun t : ℝ => (x.2, p.cartesianNewtonianField x.1 +
        p.tidal t x.1 + (p.ngSecond t - p.ngFirst t))) := by
    funext t
    rw [p.phaseRHS_eq_regularPhaseField_of_ne t x hsep,
      p.regularPhaseField_eq t x]
  rw [hformula]
  exact hregular

/-- R022: a single time-uniform spatial Lipschitz bound for the actual
full phase RHS on a common noncolliding neighborhood. The Newtonian
constant and neighborhood are supplied by R020. A common spatial tidal
Lipschitz bound Kt over the time set is assumed, not derived.
The phase-space constant 1 + Kg + Kt works for all such times. -/
theorem RelativeModel.exists_time_uniform_local_phase_lipschitz
    (p : RelativeModel) (x₀ : RelativePhase) (hsep : x₀.1 ≠ 0) :
    ∃ (positions : Set Vec3) (Kg : ℝ≥0),
      positions ∈ 𝓝 x₀.1 ∧
      ∀ (times : Set ℝ) (Kt : ℝ≥0),
        (∀ t ∈ times, LipschitzOnWith Kt (p.tidal t) positions) →
          ∃ (states : Set RelativePhase),
            states ∈ 𝓝 x₀ ∧
            ∀ t ∈ times,
              LipschitzOnWith (1 + Kg + Kt) (p.phaseRHS t) states := by
  obtain ⟨Kg, sq, hsq, hgravity⟩ :=
    p.cartesianNewtonianField_exists_lipschitzOnWith x₀.1 hsep
  let positions : Set Vec3 := sq ∩ {q : Vec3 | q ≠ 0}
  have hnoncollision : {q : Vec3 | q ≠ 0} ∈ 𝓝 x₀.1 :=
    (continuousAt_id : ContinuousAt (fun q : Vec3 => q) x₀.1).eventually_ne hsep
  have hpositions : positions ∈ 𝓝 x₀.1 :=
    Filter.inter_mem hsq hnoncollision
  have hgravity' : LipschitzOnWith Kg p.cartesianNewtonianField positions :=
    hgravity.mono Set.inter_subset_left
  refine ⟨positions, Kg, hpositions, ?_⟩
  intro times Kt htidal
  let states : Set RelativePhase := {x | x.1 ∈ positions}
  have hstates : states ∈ 𝓝 x₀ := by
    change (fun x : RelativePhase => x.1) ⁻¹' positions ∈ 𝓝 x₀
    exact (continuousAt_fst :
      ContinuousAt (fun x : RelativePhase => x.1) x₀).preimage_mem_nhds
        hpositions
  refine ⟨states, hstates, ?_⟩
  intro t ht
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  have hxpos : x.1 ∈ positions := hx
  have hypos : y.1 ∈ positions := hy
  have hxne : x.1 ≠ 0 := hxpos.2
  have hyne : y.1 ≠ 0 := hypos.2
  have hgravityDist :
      dist (p.cartesianNewtonianField x.1)
        (p.cartesianNewtonianField y.1) ≤
          (Kg : ℝ) * dist x.1 y.1 :=
    hgravity'.dist_le_mul x.1 hxpos y.1 hypos
  have htidalDist :
      dist (p.tidal t x.1) (p.tidal t y.1) ≤
        (Kt : ℝ) * dist x.1 y.1 :=
    (htidal t ht).dist_le_mul x.1 hxpos y.1 hypos
  have haccelerationDist :
      dist (p.cartesianNewtonianField x.1 + p.tidal t x.1 +
        (p.ngSecond t - p.ngFirst t))
        (p.cartesianNewtonianField y.1 + p.tidal t y.1 +
          (p.ngSecond t - p.ngFirst t)) ≤
        ((Kg : ℝ) + (Kt : ℝ)) * dist x.1 y.1 := by
    calc
      _ = dist (p.cartesianNewtonianField x.1 + p.tidal t x.1)
            (p.cartesianNewtonianField y.1 + p.tidal t y.1) := by
              simp only [dist_add_right]
      _ ≤ dist (p.cartesianNewtonianField x.1)
            (p.cartesianNewtonianField y.1) +
          dist (p.tidal t x.1) (p.tidal t y.1) :=
            dist_add_add_le _ _ _ _
      _ ≤ (Kg : ℝ) * dist x.1 y.1 +
          (Kt : ℝ) * dist x.1 y.1 :=
            add_le_add hgravityDist htidalDist
      _ = ((Kg : ℝ) + (Kt : ℝ)) * dist x.1 y.1 := by ring
  have hKgNonneg : 0 ≤ (Kg : ℝ) := Kg.property
  have hKtNonneg : 0 ≤ (Kt : ℝ) := Kt.property
  have hone : (1 : ℝ) ≤ ((1 + Kg + Kt : ℝ≥0) : ℝ) := by
    simp only [NNReal.coe_add, NNReal.coe_one]
    linarith
  have hsum : (Kg : ℝ) + (Kt : ℝ) ≤
      ((1 + Kg + Kt : ℝ≥0) : ℝ) := by
    simp only [NNReal.coe_add, NNReal.coe_one]
    linarith
  rw [p.phaseRHS_eq_regularPhaseField_of_ne t x hxne,
    p.phaseRHS_eq_regularPhaseField_of_ne t y hyne,
    p.regularPhaseField_eq t x, p.regularPhaseField_eq t y,
    Prod.dist_eq]
  apply max_le
  · calc
      dist x.2 y.2 ≤ dist x y := by
        rw [Prod.dist_eq]
        exact le_max_right _ _
      _ = (1 : ℝ) * dist x y := by ring
      _ ≤ ((1 + Kg + Kt : ℝ≥0) : ℝ) * dist x y :=
        mul_le_mul_of_nonneg_right hone dist_nonneg
  · calc
      dist (p.cartesianNewtonianField x.1 + p.tidal t x.1 +
        (p.ngSecond t - p.ngFirst t))
        (p.cartesianNewtonianField y.1 + p.tidal t y.1 +
          (p.ngSecond t - p.ngFirst t)) ≤
        ((Kg : ℝ) + (Kt : ℝ)) * dist x.1 y.1 :=
          haccelerationDist
      _ ≤ ((Kg : ℝ) + (Kt : ℝ)) * dist x y := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        rw [Prod.dist_eq]
        exact le_max_left _ _
      _ ≤ ((1 + Kg + Kt : ℝ≥0) : ℝ) * dist x y :=
        mul_le_mul_of_nonneg_right hsum dist_nonneg

end AsteroidPairs
