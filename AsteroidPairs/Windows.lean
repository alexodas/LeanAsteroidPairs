module

public import Mathlib

public section

/-! The set-theoretic bridge from pointwise non-events outside the chosen
candidate windows to a universal containment of all event times. -/
namespace AsteroidPairs

theorem event_times_subset_candidate_windows
    (eventTimes period candidateWindows : Set ℝ)
    (excluded : ∀ t ∈ period, t ∉ candidateWindows → t ∉ eventTimes) :
    eventTimes ∩ period ⊆ candidateWindows := by
  intro t ht
  by_contra hnot
  exact excluded t ht.2 hnot ht.1

end AsteroidPairs
