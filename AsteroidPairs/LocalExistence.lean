module

public import AsteroidPairs.Noncollision
public import Mathlib.Analysis.ODE.ExistUnique

public section

/-!
# M001: local Cauchy existence for the physical phase-space model

The relative second-order equation is written in first-order phase space
`(position, velocity)`. To use the Banach-space Picard--Lindelöf API, the
right-hand side is extended to the collision point by an *arbitrary* value;
the equation is recovered exactly wherever the position is nonzero.

The main theorem proves existence of an actual local integral curve for
the model, and establishes noncollision on an open neighborhood of the
initial epoch whenever the initial separation is nonzero.

**Open obligations:** R020 establishes Cartesian Newtonian regularity.
R021 further derives fixed-time local spatial Lipschitz regularity of
the *complete* noncolliding phase field when the tidal force is C¹ in
position; time-only NG terms require no spatial Lipschitz assumption.
R022 proves conditional uniform spatial bounds and fixed-state time
continuity; R023 proves conditional joint continuity. R024 now
establishes a local magnitude bound on a collision-free cylinder.
R025 proves that one radius supports the field bound and spatial
Lipschitzness. R026 derives the full conditional Picard--Lindelöf structure
under stronger all-position temporal tidal/NG assumptions.
R027 composes R026 with the present R018 theorem so that
local solution existence follows from explicit conditional force
regularity instead of a supplied Picard--Lindelöf certificate.
Verifying those assumptions for observational forces remains open.
R018 itself does not prove uniqueness or global continuation and does
not provide a data-calibrated existence interval. R028 separately proves local uniqueness of classical physical
phase solution germs (Lean run #70). R029 uses R027 to construct a local `RelativeMotion` and apply
R016's torque identity (Lean run #73).
-/

open Set Filter
open scoped NNReal Topology

namespace AsteroidPairs

/-- Phase space with Cartesian relative position and relative velocity. -/
abbrev RelativePhase := Vec3 × Vec3

/-- First-order relative dynamics. At the singular collision point the
velocity-derivative component is assigned zero solely to define a total
field suitable for applying Mathlib's general ODE existence theorem.
The theorem below uses the physical acceleration only away from collision;
the totalized field at the origin is NOT a physical collision model. -/
noncomputable def RelativeModel.phaseRHS (p : RelativeModel)
    (t : ℝ) (x : RelativePhase) : RelativePhase :=
  (x.2, if h : x.1 ≠ 0 then
    p.acceleration t {
      separation := x.1
      velocity := x.2
      separation_ne_zero := h
    } else 0)

/-- On the nonsingular domain the phase field is exactly the
coupled physical ODE `q' = v`, `v' = acceleration`. -/
theorem RelativeModel.phaseRHS_of_noncollision
    (p : RelativeModel) (t : ℝ) (x : RelativePhase)
    (hne : x.1 ≠ 0) :
    p.phaseRHS t x =
      (x.2, p.acceleration t {
        separation := x.1
        velocity := x.2
        separation_ne_zero := hne
      }) := by
  simp only [RelativeModel.phaseRHS, dite_eq_left hne]

/-- R018: **local, noncolliding existence under explicit Picard--Lindelöf
hypotheses for the model's actual phase-space field**. The initial
position is nonzero. The PL hypothesis establishes the existence of a
solution on a closed time interval, and differentiability at the
interior initial epoch provides continuity. Continuity then supplies
an open neighborhood on which the solution remains noncolliding.
On that neighborhood the derivative is the genuine physical phase ODE.

No collision-free solution or nonemptiness premise is assumed in the
conclusion. The PL hypothesis is not yet proved for the astronomical
uncertainty family, nor is uniqueness established by this theorem. -/
theorem RelativeModel.exists_local_noncolliding_phase_of_picard
    (p : RelativeModel) {tmin tmax : ℝ}
    (t₀ : Set.Icc tmin tmax) (q₀ v₀ : Vec3)
    (hq₀ : q₀ ≠ 0)
    (htmin : tmin < (t₀ : ℝ))
    (htmax : (t₀ : ℝ) < tmax)
    (a L K : ℝ≥0)
    (hPL : IsPicardLindelof p.phaseRHS t₀ (q₀, v₀) a 0 L K) :
    ∃ (α : ℝ → RelativePhase) (window : Set ℝ),
      α (t₀ : ℝ) = (q₀, v₀) ∧
      window ∈ 𝓝 (t₀ : ℝ) ∧
      window ⊆ Set.Ioo tmin tmax ∧
      ∀ t ∈ window,
        ∃ hne : (α t).1 ≠ 0,
          HasDerivAt α
            ((α t).2, p.acceleration t {
              separation := (α t).1
              velocity := (α t).2
              separation_ne_zero := hne
            }) t := by
  obtain ⟨α, hinit, hder⟩ :=
    hPL.exists_eq_forall_mem_Icc_hasDerivWithinAt₀
  have hder₀ : HasDerivAt α (p.phaseRHS (t₀ : ℝ) (α (t₀ : ℝ))) (t₀ : ℝ) :=
    (hder (t₀ : ℝ) t₀.property).hasDerivAt
      (Icc_mem_nhds htmin htmax)
  have hcont : ContinuousAt (fun t : ℝ => (α t).1) (t₀ : ℝ) :=
    hder₀.continuousAt.fst
  have hne₀ : (α (t₀ : ℝ)).1 ≠ 0 := by
    simpa only [hinit] using hq₀
  have hnear : {t : ℝ | (α t).1 ≠ 0} ∈ 𝓝 (t₀ : ℝ) :=
    hcont.eventually_ne hne₀
  let window : Set ℝ :=
    Set.Ioo tmin tmax ∩ {t : ℝ | (α t).1 ≠ 0}
  have hwindow : window ∈ 𝓝 (t₀ : ℝ) :=
    Filter.inter_mem (Ioo_mem_nhds htmin htmax) hnear
  refine ⟨α, window, hinit, hwindow, Set.inter_subset_left, ?_⟩
  intro t ht
  obtain ⟨htI, hne⟩ := ht
  have hderAt : HasDerivAt α (p.phaseRHS t (α t)) t :=
    (hder t ⟨le_of_lt htI.1, le_of_lt htI.2⟩).hasDerivAt
      (Icc_mem_nhds htI.1 htI.2)
  refine ⟨hne, ?_⟩
  simpa only [p.phaseRHS_of_noncollision t (α t) hne] using hderAt

end AsteroidPairs
