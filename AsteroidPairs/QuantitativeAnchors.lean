module

public import AsteroidPairs.UniformAnchoredFamily

public section

/-!
# R054 — Quantitative source separation from finitely many anchors

Unlike R053's existential small safe radius, this result takes a proposed
positive clearance `d` as *explicit input*. If each finite geometric
anchor is at least `d + ε + δq` from collision, and each admitted source
is within `ε` of an anchor at the scenario's own initial position,
then every displacement on that scenario's `δq` spatial ball is
at least `d` from collision throughout the prescribed time window.

The proof is only the metric triangle inequality, but it makes a
numerically checkable geometric precondition reusable later. It does
not compute `d` from observed ephemerides, imply a force derivative
bound, certify source histories, or guarantee a populated scenario set.
-/

open scoped NNReal Topology

namespace AsteroidPairs

/-- R054: a caller-supplied positive clearance `d` is preserved on
all scenario-centered spatial balls if each nominal anchor has enough
clearance for the enclosure error and the spatial radius.

This is an explicit *lower-distance certificate*, not a numerical
evaluation of the gravitational field or a trajectory-existence result. -/
theorem CorrelatedRelativeAdmissibility.uniform_positive_source_separation_of_anchors
    (a : CorrelatedRelativeAdmissibility)
    (anchors : List Vec3) (t₀ δt δq ε d : ℝ)
    (hd : 0 < d)
    (hanchor : ∀ anchor ∈ anchors,
      d + ε + δq ≤ dist anchor (0 : Vec3))
    (hcenters : ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ source ∈ s.sources,
          ∃ anchor ∈ anchors,
            dist ((source t).displacement + s.initialPhase.1)
              anchor ≤ ε) :
    ∀ s ∈ a.scenarios,
      ∀ t ∈ Metric.ball t₀ δt,
        ∀ q ∈ Metric.ball s.initialPhase.1 δq,
          ∀ source ∈ s.sources,
            d ≤ dist ((source t).displacement + q)
              (0 : Vec3) ∧
            (source t).displacement + q ≠ 0 := by
  intro s hs t ht q hq source hsource
  obtain ⟨anchor, ha, hnear⟩ :=
    hcenters s hs t ht source hsource
  have hball : dist q s.initialPhase.1 < δq :=
    Metric.mem_ball.mp hq
  have hshift :
      dist ((source t).displacement + q) anchor < δq + ε := by
    calc
      dist ((source t).displacement + q) anchor ≤
          dist ((source t).displacement + q)
            ((source t).displacement + s.initialPhase.1) +
          dist ((source t).displacement + s.initialPhase.1)
            anchor := dist_triangle _ _ _
      _ = dist q s.initialPhase.1 +
          dist ((source t).displacement + s.initialPhase.1)
            anchor := by rw [dist_add_left]
      _ < δq + ε := add_lt_add_of_lt_of_le hball hnear
  have htriangle :
      dist anchor (0 : Vec3) ≤
        dist anchor ((source t).displacement + q) +
          dist ((source t).displacement + q) (0 : Vec3) :=
    dist_triangle _ _ _
  have hsep : d ≤ dist ((source t).displacement + q) (0 : Vec3) := by
    have hreverse :
        dist anchor ((source t).displacement + q) < δq + ε := by
      simpa only [dist_comm] using hshift
    have ha := hanchor anchor ha
    linarith
  refine ⟨hsep, ?_⟩
  intro hzero
  have hle : d ≤ 0 := by simpa [hzero] using hsep
  linarith

end AsteroidPairs
