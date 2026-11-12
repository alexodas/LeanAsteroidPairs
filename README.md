# LeanAsteroidPairs

**Formal verification in Lean 4 of asteroid-pair convergence and exclusion
windows under gravitational and non-gravitational perturbations.**

We aim to certify the impossibility of simultaneous small separation and
low relative speed for *every* admissible initial state, mutual mass and
non-gravitational force history, rather than sample clones.

**Current mathematical status:** two **conditional** angular-momentum
exclusion lemmas and a set-theoretic window-containment lemma. These do NOT
yet derive dynamical bounds from Newtonian equations or certify a real pair.

## Core criterion

Let q, v be relative position and velocity and let h be a function that
satisfies ‖h(t)‖ ≤ ‖q(t)‖ ‖v(t)‖. If
‖h(t₀)‖ ≥ Hmin and ‖h(t) − h(t₀)‖ ≤ B for every t in the window, then

```text
Hmin > d * speedLimit + B
```

excludes a simultaneous event ‖q(t)‖ ≤ d and ‖v(t)‖ ≤ speedLimit.

This is a classical conditional implication, not yet a new physical theorem.

## Build / verification

- Lean 4.35.0, Mathlib pinned to `56a005855ea17e0b0958f73ec801ae140b0a1679`
- `lake exe cache get`
- `lake build AsteroidPairs Challenge Solution`
- One workflow `.github/workflows/comparator.yml`: full source build
  **followed by** independent-kernel Comparator checking.
- `Challenge.lean` independently states selected theorems with intentional
  placeholders; `Solution.lean` exposes substantive proofs.

See [PALOMAR.md](PALOMAR.md) for exact scope and scientific limitations.
Workflow pattern inspired by the read-only
[`spectral_geometry`](https://github.com/alexodas/spectral_geometry).
