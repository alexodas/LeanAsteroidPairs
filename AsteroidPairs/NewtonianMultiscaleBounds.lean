module

public import AsteroidPairs.NewtonianLocalTidalBounds
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.MeanValue

public section

/-!
# Certified vertex bounds for the common-displacement force residual

Use the established sharp endpoint bound on the Newtonian derivative
to prove a quadratic Taylor remainder. Triangular interpolation then
provides a certified interval for the supremum of the common-displacement
residual. The geometry is separated from the covering generator.
-/

open scoped InnerProductSpace Topology

namespace AsteroidPairs

/-- A second-order Taylor remainder for the actual Newtonian field.
The displacement segment, not just its endpoints, must be safe. -/
theorem physicalNewtonianAcceleration_taylor_remainder_le
    (μ d : ℝ) (x v : PhysicalVec3) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hclear : ∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖x + t • v‖) :
    ‖physicalNewtonianAcceleration μ (x + v) -
        physicalNewtonianAcceleration μ x -
        (fderiv ℝ (physicalNewtonianAcceleration μ) x) v‖ ≤
      (3 * μ / d ^ 4) * ‖v‖ ^ 2 := by
  let g := physicalNewtonianAcceleration μ
  let C : ℝ := (6 * μ / d ^ 4) * ‖v‖ ^ 2
  let H : ℝ → PhysicalVec3 := fun t => g (x + t • v) - g x -
    t • ((fderiv ℝ g x) v)
  let H' : ℝ → PhysicalVec3 := fun t =>
    (fderiv ℝ g (x + t • v) - fderiv ℝ g x) v
  have hx : d ≤ ‖x‖ := by
    simpa only [zero_smul, add_zero] using hclear 0 (by constructor <;> norm_num)
  have hderiv : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivAt H (H' t) t := by
    intro t ht
    have hne : x + t • v ≠ 0 :=
      norm_ne_zero_iff.mp (ne_of_gt (hd.trans_le (hclear t ht)))
    have hlin : HasDerivAt (fun u : ℝ => u • ((fderiv ℝ g x) v))
        ((fderiv ℝ g x) v) t := by
      simpa only [id_eq, one_smul] using (hasDerivAt_id t).smul_const ((fderiv ℝ g x) v)
    change HasDerivAt _ ((fderiv ℝ g (x + t • v) - fderiv ℝ g x) v) t
    rw [ContinuousLinearMap.sub_apply]
    exact ((physicalNewtonianAcceleration_segment_hasDerivAt μ x v t hne).sub_const
      (g x)).sub hlin
  have hb : ∀ t ∈ Set.Ico (0 : ℝ) 1, ‖H' t‖ ≤ C * t := by
    intro t ht
    let B : PhysicalVec3 →L[ℝ] PhysicalVec3 :=
      fderiv ℝ g (x + t • v) - fderiv ℝ g x
    have hB := physicalNewtonianAcceleration_fderiv_sub_opNorm_le μ d
      (x + t • v) x hμ hd (hclear t ⟨ht.1, ht.2.le⟩) hx
    have heq : x + t • v - x = t • v := by abel
    rw [heq, norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1] at hB
    change ‖B v‖ ≤ C * t
    calc
      _ ≤ ‖B‖ * ‖v‖ := B.le_opNorm v
      _ ≤ ((6 * μ / d ^ 4) * (t * ‖v‖)) * ‖v‖ :=
        mul_le_mul_of_nonneg_right hB (norm_nonneg v)
      _ = _ := by dsimp only [C]; ring
  have hpoly : ∀ t : ℝ, HasDerivAt (fun u : ℝ => (C / 2) * u ^ 2) (C * t) t := by
    intro t
    convert ((hasDerivAt_id t).pow 2).const_mul (C / 2) using 1 <;> simp <;> ring
  have hcont : ContinuousOn H (Set.Icc (0 : ℝ) 1) :=
    fun t ht => (hderiv t ht).continuousAt.continuousWithinAt
  have hright : ∀ t ∈ Set.Ico (0 : ℝ) 1,
      HasDerivWithinAt H (H' t) (Set.Ici t) t :=
    fun t ht => (hderiv t ⟨ht.1, ht.2.le⟩).hasDerivWithinAt
  have hzero : ‖H 0‖ ≤ (C / 2) * (0 : ℝ) ^ 2 := by
    simp [H]
  have h := image_norm_le_of_norm_deriv_right_le_deriv_boundary hcont hright
    hzero hpoly hb (show (1 : ℝ) ∈ Set.Icc 0 1 by constructor <;> norm_num)
  dsimp only [H] at h
  simp only [one_smul, one_pow, mul_one] at h
  change _ ≤ (3 * μ / d ^ 4) * ‖v‖ ^ 2
  calc
    _ ≤ C / 2 := h
    _ = _ := by dsimp only [C]; ring

/-- Exact differential acceleration change due to common displacement.
The first body is at a relative to the source before the displacement,
the second at a+q. -/
noncomputable def physicalCommonDisplacementResidual (μ : ℝ) (a q δ : PhysicalVec3) : PhysicalVec3 :=
  (physicalNewtonianAcceleration μ (a + q + δ) -
    physicalNewtonianAcceleration μ (a + δ)) -
    (physicalNewtonianAcceleration μ (a + q) - physicalNewtonianAcceleration μ a)

/-- Taylor remainder of the differential residual. The two endpoint
displacement segments have clearance; the pair segment is not required. -/
theorem physicalCommonDisplacementResidual_taylor_le
    (μ d : ℝ) (a q p v : PhysicalVec3) (hμ : 0 ≤ μ) (hd : 0 < d)
    (hclear : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + p + t • (v - p)‖)
    (hclearq : ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + q + p + t • (v - p)‖) :
    ‖physicalCommonDisplacementResidual μ a q v -
        physicalCommonDisplacementResidual μ a q p -
        (fderiv ℝ (physicalNewtonianAcceleration μ) (a + q + p) -
          fderiv ℝ (physicalNewtonianAcceleration μ) (a + p)) (v - p)‖ ≤
      (6 * μ / d ^ 4) * ‖v - p‖ ^ 2 := by
  let g := physicalNewtonianAcceleration μ
  let E₁ := g (a + v) - g (a + p) - (fderiv ℝ g (a + p)) (v - p)
  let E₂ := g (a + q + v) - g (a + q + p) -
    (fderiv ℝ g (a + q + p)) (v - p)
  have h1 := physicalNewtonianAcceleration_taylor_remainder_le μ d (a + p)
    (v - p) hμ hd hclear
  have h2 := physicalNewtonianAcceleration_taylor_remainder_le μ d (a + q + p)
    (v - p) hμ hd hclearq
  have he1 : a + p + (v - p) = a + v := by abel
  have he2 : a + q + p + (v - p) = a + q + v := by abel
  rw [he1] at h1
  rw [he2] at h2
  have heq : physicalCommonDisplacementResidual μ a q v -
        physicalCommonDisplacementResidual μ a q p -
        (fderiv ℝ g (a + q + p) - fderiv ℝ g (a + p)) (v - p) = E₂ - E₁ := by
    rw [ContinuousLinearMap.sub_apply]
    dsimp only [physicalCommonDisplacementResidual, E₁, E₂, g]
    abel
  change ‖physicalCommonDisplacementResidual μ a q v -
        physicalCommonDisplacementResidual μ a q p -
        (fderiv ℝ g (a + q + p) - fderiv ℝ g (a + p)) (v - p)‖ ≤ _
  rw [heq]
  calc
    _ ≤ ‖E₂‖ + ‖E₁‖ := norm_sub_le _ _
    _ ≤ (3 * μ / d ^ 4) * ‖v - p‖ ^ 2 +
        (3 * μ / d ^ 4) * ‖v - p‖ ^ 2 := add_le_add h2 h1
    _ = _ := by ring

/-- Weighted Euclidean variance about an arbitrary circumcenter. -/
theorem physicalTriangle_weighted_sq_le_of_center
    (x y z c p : PhysicalVec3) (s t u R2 : ℝ)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) (hsum : s + t + u = 1)
    (hp : s • x + t • y + u • z = p)
    (hx : ‖x - c‖ ^ 2 ≤ R2) (hy : ‖y - c‖ ^ 2 ≤ R2)
    (hz : ‖z - c‖ ^ 2 ≤ R2) :
    s * ‖x - p‖ ^ 2 + t * ‖y - p‖ ^ 2 + u * ‖z - p‖ ^ 2 ≤ R2 := by
  have hsc : s • c + t • c + u • c = c := by
    rw [← add_smul, ← add_smul, hsum, one_smul]
  have hp' : s • (x - c) + t • (y - c) + u • (z - c) = p - c := by
    calc
      _ = (s • x + t • y + u • z) - (s • c + t • c + u • c) := by
        simp only [smul_sub]
        abel
      _ = _ := by rw [hp, hsc]
  have h := physicalTriangle_weighted_sq_le_of_radius (x-c) (y-c) (z-c)
    s t u R2 hs ht hu hsum hx hy hz
  dsimp only at h
  rw [hp'] at h
  have hxe : x - c - (p - c) = x - p := by abel
  have hye : y - c - (p - c) = y - p := by abel
  have hze : z - c - (p - c) = z - p := by abel
  simpa only [hxe, hye, hze] using h

private theorem physical_weighted_norm_le
    (x y z : PhysicalVec3) (s t u : ℝ)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) :
    ‖s • x + t • y + u • z‖ ≤ s * ‖x‖ + t * ‖y‖ + u * ‖z‖ := by
  calc
    _ ≤ ‖s • x + t • y‖ + ‖u • z‖ := norm_add_le _ _
    _ ≤ (‖s • x‖ + ‖t • y‖) + ‖u • z‖ :=
      add_le_add (norm_add_le _ _) (le_refl _)
    _ = _ := by simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg hs,
      abs_of_nonneg ht, abs_of_nonneg hu]

/-- Interpolation with a common linear Taylor term. The weights cancel
that term exactly; only the squared geometric variance remains. -/
theorem physicalTriangle_norm_le_of_taylor
    (G : PhysicalVec3 → PhysicalVec3) (A : PhysicalVec3 →L[ℝ] PhysicalVec3)
    (x y z c p : PhysicalVec3) (s t u K R2 L : ℝ)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) (hsum : s + t + u = 1)
    (hp : s • x + t • y + u • z = p) (hK : 0 ≤ K)
    (hx : ‖x - c‖ ^ 2 ≤ R2) (hy : ‖y - c‖ ^ 2 ≤ R2) (hz : ‖z - c‖ ^ 2 ≤ R2)
    (hLx : ‖G x‖ ≤ L) (hLy : ‖G y‖ ≤ L) (hLz : ‖G z‖ ≤ L)
    (hRx : ‖G x - G p - A (x - p)‖ ≤ K * ‖x - p‖ ^ 2)
    (hRy : ‖G y - G p - A (y - p)‖ ≤ K * ‖y - p‖ ^ 2)
    (hRz : ‖G z - G p - A (z - p)‖ ≤ K * ‖z - p‖ ^ 2) :
    ‖G p‖ ≤ L + K * R2 := by
  let e₁ := G x - G p - A (x - p)
  let e₂ := G y - G p - A (y - p)
  let e₃ := G z - G p - A (z - p)
  have hsp : s • p + t • p + u • p = p := by
    rw [← add_smul, ← add_smul, hsum, one_smul]
  have hsg : s • G p + t • G p + u • G p = G p := by
    rw [← add_smul, ← add_smul, hsum, one_smul]
  have hzero : s • (x - p) + t • (y - p) + u • (z - p) = 0 := by
    calc
      _ = (s • x + t • y + u • z) - (s • p + t • p + u • p) := by
        simp only [smul_sub]
        abel
      _ = _ := by rw [hp, hsp, sub_self]
  have hlin : s • A (x - p) + t • A (y - p) + u • A (z - p) = 0 := by
    calc
      _ = A (s • (x-p) + t • (y-p) + u • (z-p)) := by
        simp only [map_add, map_smul]
      _ = _ := by rw [hzero, map_zero]
  have hG : G p = (s • G x + t • G y + u • G z) -
      (s • e₁ + t • e₂ + u • e₃) := by
    symm
    dsimp only [e₁, e₂, e₃]
    simp only [smul_sub]
    calc
      _ = (s • G p + t • G p + u • G p) +
          (s • A (x-p) + t • A (y-p) + u • A (z-p)) := by abel
      _ = _ := by rw [hsg, hlin, add_zero]
  have hvertex : ‖s • G x + t • G y + u • G z‖ ≤ L := by
    calc
      _ ≤ s * ‖G x‖ + t * ‖G y‖ + u * ‖G z‖ :=
        physical_weighted_norm_le _ _ _ s t u hs ht hu
      _ ≤ s * L + t * L + u * L := add_le_add
        (add_le_add (mul_le_mul_of_nonneg_left hLx hs) (mul_le_mul_of_nonneg_left hLy ht))
        (mul_le_mul_of_nonneg_left hLz hu)
      _ = (s + t + u) * L := by ring
      _ = _ := by rw [hsum, one_mul]
  have hvar := physicalTriangle_weighted_sq_le_of_center x y z c p s t u R2
    hs ht hu hsum hp hx hy hz
  have herr : ‖s • e₁ + t • e₂ + u • e₃‖ ≤ K * R2 := by
    calc
      _ ≤ s * ‖e₁‖ + t * ‖e₂‖ + u * ‖e₃‖ :=
        physical_weighted_norm_le _ _ _ s t u hs ht hu
      _ ≤ s * (K * ‖x-p‖ ^ 2) + t * (K * ‖y-p‖ ^ 2) + u * (K * ‖z-p‖ ^ 2) :=
        add_le_add
          (add_le_add (mul_le_mul_of_nonneg_left hRx hs) (mul_le_mul_of_nonneg_left hRy ht))
          (mul_le_mul_of_nonneg_left hRz hu)
      _ = K * (s * ‖x-p‖ ^ 2 + t * ‖y-p‖ ^ 2 + u * ‖z-p‖ ^ 2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hvar hK
  rw [hG]
  exact (norm_sub_le _ _).trans (add_le_add hvertex herr)

/-- Exact squared circumradius of an equal-leg triangle, expressed
through the cosine of its apex angle. The apex is the origin. -/
theorem physicalEqualLegTriangle_circumradius_sq
    (e f : PhysicalVec3) (H c : ℝ) (hc : 0 < 1 + c)
    (he : ‖e‖ ^ 2 = H) (hf : ‖f‖ ^ 2 = H)
    (hef : ⟪e, f⟫_ℝ = c * H) :
    let o : PhysicalVec3 := (1 / (2 * (1+c)) : ℝ) • (e+f)
    ‖o‖ ^ 2 = H / (2 * (1+c)) ∧
      ‖e-o‖ ^ 2 = H / (2 * (1+c)) ∧
      ‖f-o‖ ^ 2 = H / (2 * (1+c)) := by
  let o : PhysicalVec3 := (1 / (2 * (1+c)) : ℝ) • (e+f)
  have hden : (2 * (1+c) : ℝ) ≠ 0 := ne_of_gt (by positivity)
  have hsum : ‖e+f‖ ^ 2 = 2 * (1+c) * H := by
    rw [norm_add_sq_real, he, hf, hef]
    ring
  have ho : ‖o‖ ^ 2 = H / (2 * (1+c)) := by
    dsimp only [o]
    rw [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs, hsum]
    field_simp [hden] <;> ring
  have hei : ⟪e, o⟫_ℝ = H / 2 := by
    dsimp only [o]
    rw [real_inner_smul_right, inner_add_right, real_inner_self_eq_norm_sq, he, hef]
    field_simp [hden] <;> ring
  have hfi : ⟪f, o⟫_ℝ = H / 2 := by
    dsimp only [o]
    rw [real_inner_smul_right, inner_add_right, real_inner_self_eq_norm_sq, hf]
    have hfe : ⟪f, e⟫_ℝ = c * H := (real_inner_comm e f).trans hef
    rw [hfe]
    field_simp [hden] <;> ring
  change ‖o‖ ^ 2 = _ ∧ ‖e-o‖ ^ 2 = _ ∧ ‖f-o‖ ^ 2 = _
  refine ⟨ho, ?_, ?_⟩
  · rw [norm_sub_sq_real, he, ho, hei]
    ring
  · rw [norm_sub_sq_real, hf, ho, hfi]
    ring

/-- Short-diagonal half of a 45-degree rhombus. The squared
circumradius is strictly smaller than the square's at equal positive side. -/
theorem physicalRhombusShortTriangle_circumradius_sq
    (e f : PhysicalVec3) (h : ℝ)
    (he : ‖e‖ ^ 2 = h ^ 2) (hf : ‖f‖ ^ 2 = h ^ 2)
    (hef : ⟪e, f⟫_ℝ = (Real.sqrt 2 / 2) * h ^ 2) :
    let o : PhysicalVec3 := (1 / (2 + Real.sqrt 2) : ℝ) • (e+f)
    ‖o‖ ^ 2 = h ^ 2 / (2 + Real.sqrt 2) ∧
      ‖e-o‖ ^ 2 = h ^ 2 / (2 + Real.sqrt 2) ∧
      ‖f-o‖ ^ 2 = h ^ 2 / (2 + Real.sqrt 2) := by
  have hden : (2 : ℝ) * (1 + Real.sqrt 2 / 2) = 2 + Real.sqrt 2 := by ring
  simpa only [hden] using physicalEqualLegTriangle_circumradius_sq e f
    (h ^ 2) (Real.sqrt 2 / 2) (by positivity) he hf hef

/-- The rhombic squared-radius correction is strictly smaller than
the square correction for any nonzero side length. -/
theorem physicalRhombus_radius_sq_lt_square (h : ℝ) (hh : h ≠ 0) :
    h ^ 2 / (2 + Real.sqrt 2) < h ^ 2 / 2 := by
  have hs : 0 < Real.sqrt (2 : ℝ) := Real.sqrt_pos.2 (by norm_num)
  exact div_lt_div_of_pos_left (sq_pos_of_ne_zero hh) (by norm_num) (by linarith)

/-- A certified continuous-domain bracket. V contains sampled
vertices in U, L is an attained maximum over V, and every p in U
has a triangle of vertices in V with the given squared-radius budget.
For this first version, every segment between U and V is safe at
both displaced endpoints. This is stronger than cell-local clearance. -/
theorem physicalCommonDisplacementResidual_sSup_bracket_of_triangles
    (μ d R2 L : ℝ) (a q : PhysicalVec3) (U V : Set PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hVU : V ⊆ U)
    (hL : ∀ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ ≤ L)
    (hatt : ∃ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ = L)
    (hcover : ∀ p ∈ U, ∃ x ∈ V, ∃ y ∈ V, ∃ z ∈ V,
      ∃ (c : PhysicalVec3) (s t u : ℝ),
        0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧ s • x + t • y + u • z = p ∧
          ‖x-c‖ ^ 2 ≤ R2 ∧ ‖y-c‖ ^ 2 ≤ R2 ∧ ‖z-c‖ ^ 2 ≤ R2)
    (hclear : ∀ p ∈ U, ∀ v ∈ V, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + p + t • (v-p)‖ ∧ d ≤ ‖a + q + p + t • (v-p)‖) :
    L ≤ sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ∧
    sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ≤
      L + (6 * μ / d ^ 4) * R2 := by
  let G := physicalCommonDisplacementResidual μ a q
  have hb : ∀ p ∈ U, ‖G p‖ ≤ L + (6 * μ / d ^ 4) * R2 := by
    intro p hp
    obtain ⟨x, hx, y, hy, z, hz, c, s, t, u, hs, ht, hu, hsum, hmean, hxc, hyc, hzc⟩ :=
      hcover p hp
    let A : PhysicalVec3 →L[ℝ] PhysicalVec3 :=
      fderiv ℝ (physicalNewtonianAcceleration μ) (a+q+p) -
        fderiv ℝ (physicalNewtonianAcceleration μ) (a+p)
    have hrem : ∀ v ∈ V, ‖G v - G p - A (v-p)‖ ≤
        (6 * μ / d ^ 4) * ‖v-p‖ ^ 2 := by
      intro v hv
      exact physicalCommonDisplacementResidual_taylor_le μ d a q p v hμ hd
        (fun τ hτ => (hclear p hp v hv τ hτ).1)
        (fun τ hτ => (hclear p hp v hv τ hτ).2)
    exact physicalTriangle_norm_le_of_taylor G A x y z c p s t u (6 * μ / d ^ 4)
      R2 L hs ht hu hsum hmean (by positivity) hxc hyc hzc
      (hL x hx) (hL y hy) (hL z hz) (hrem x hx) (hrem y hy) (hrem z hz)
  let S : Set ℝ := (fun v => ‖G v‖) '' U
  have hbound : ∀ b ∈ S, b ≤ L + (6 * μ / d ^ 4) * R2 := by
    rintro b ⟨p, hp, rfl⟩
    exact hb p hp
  obtain ⟨v, hv, heq⟩ := hatt
  have hmem : L ∈ S := ⟨v, hVU hv, heq⟩
  change L ≤ sSup S ∧ sSup S ≤ _
  exact ⟨le_csSup ⟨_, hbound⟩ hmem, csSup_le ⟨L, hmem⟩ hbound⟩

/-- Silver-ratio specialization: a supplied cover of triangles whose
squared circumradii are bounded by half the squared deflated side.
This is a conditional precision theorem, not a tiling existence theorem. -/
theorem physicalCommonDisplacementResidual_sSup_bracket_silver
    (μ d h0 L : ℝ) (k : ℕ) (a q : PhysicalVec3) (U V : Set PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hVU : V ⊆ U)
    (hL : ∀ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ ≤ L)
    (hatt : ∃ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ = L)
    (hcover : ∀ p ∈ U, ∃ x ∈ V, ∃ y ∈ V, ∃ z ∈ V,
      ∃ (c : PhysicalVec3) (s t u : ℝ),
        0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧ s • x + t • y + u • z = p ∧
          ‖x-c‖ ^ 2 ≤ (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / 2 ∧
          ‖y-c‖ ^ 2 ≤ (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / 2 ∧
          ‖z-c‖ ^ 2 ≤ (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / 2)
    (hclear : ∀ p ∈ U, ∀ v ∈ V, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + p + t • (v-p)‖ ∧ d ≤ ‖a + q + p + t • (v-p)‖) :
    L ≤ sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ∧
    sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ≤
      L + (3 * μ / d ^ 4) * (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 := by
  obtain ⟨hl, hu⟩ := physicalCommonDisplacementResidual_sSup_bracket_of_triangles
    μ d ((h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / 2) L a q U V
    hμ hd hVU hL hatt hcover hclear
  refine ⟨hl, hu.trans_eq ?_⟩
  ring

/-- Certified quadratic precision for the exact Newtonian common-displacement
residual on a convex region covered by triangles from the square and
short-diagonal 45-degree rhombus prototypes. The covering is supplied,
not constructed. Choose κ = 0 for mixed covers, or κ = √2/2 for
all short-diagonal rhombic triangles. -/
theorem physicalCommonDisplacementResidual_octagonal_precision
    (μ d h0 κ L : ℝ) (k : ℕ) (a q : PhysicalVec3) (U V : Set PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hh0 : 0 < h0) (hκ : 0 ≤ κ)
    (hconv : Convex ℝ U) (hVU : V ⊆ U)
    (hclear : ∀ v ∈ U, d ≤ ‖a+v‖ ∧ d ≤ ‖a+q+v‖)
    (hL : ∀ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ ≤ L)
    (hatt : ∃ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ = L)
    (hcover : ∀ p ∈ U, ∃ (x e f : PhysicalVec3) (c s t u : ℝ),
      x ∈ V ∧ x+e ∈ V ∧ x+f ∈ V ∧
      (c = 0 ∨ c = Real.sqrt 2 / 2) ∧ κ ≤ c ∧
      ‖e‖ ^ 2 = (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = c * (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = p) :
    L ≤ sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ∧
    sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ≤
      L + (3 * μ / d ^ 4) * (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / (1+κ) := by
  let h : ℝ := h0 / (1 + Real.sqrt 2) ^ k
  let R2 : ℝ := h ^ 2 / (2 * (1+κ))
  have hpaths : ∀ p ∈ U, ∀ v ∈ V, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + p + t • (v-p)‖ ∧ d ≤ ‖a+q+p+t • (v-p)‖ := by
    intro p hp v hv t ht
    have hpv : p + (v-p) ∈ U := by
      have heq : p+(v-p) = v := by abel
      rw [heq]
      exact hVU hv
    have htU : p + t • (v-p) ∈ U := hconv.add_smul_mem hp hpv ht
    have hsafe := hclear _ htU
    constructor
    · simpa only [add_assoc] using hsafe.1
    · simpa only [add_assoc] using hsafe.2
  have htri : ∀ p ∈ U, ∃ x ∈ V, ∃ y ∈ V, ∃ z ∈ V,
      ∃ (o : PhysicalVec3) (s t u : ℝ),
        0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧ s • x + t • y + u • z = p ∧
          ‖x-o‖ ^ 2 ≤ R2 ∧ ‖y-o‖ ^ 2 ≤ R2 ∧ ‖z-o‖ ^ 2 ≤ R2 := by
    intro p hp
    obtain ⟨x, e, f, c, s, t, u, hx, hxe, hxf, hcshape, hκc,
      he, hf, hef, hs, ht, hu, hsum, hmean⟩ := hcover p hp
    have hc : 0 < 1+c := by linarith
    let o : PhysicalVec3 := (1 / (2 * (1+c)) : ℝ) • (e+f)
    have hrad := physicalEqualLegTriangle_circumradius_sq e f (h ^ 2) c hc he hf hef
    change ‖o‖ ^ 2 = h ^ 2 / (2*(1+c)) ∧
      ‖e-o‖ ^ 2 = h ^ 2 / (2*(1+c)) ∧
      ‖f-o‖ ^ 2 = h ^ 2 / (2*(1+c)) at hrad
    have hR : h ^ 2 / (2*(1+c)) ≤ R2 := by
      dsimp only [R2]
      exact div_le_div_of_nonneg_left (sq_nonneg h) (by linarith) (by linarith)
    refine ⟨x, hx, x+e, hxe, x+f, hxf, x+o, s, t, u, hs, ht, hu, hsum, hmean, ?_, ?_, ?_⟩
    · have h0e : x - (x+o) = -o := by abel
      rw [h0e, norm_neg, hrad.1]
      exact hR
    · have heq : x+e-(x+o) = e-o := by abel
      rw [heq, hrad.2.1]
      exact hR
    · have heq : x+f-(x+o) = f-o := by abel
      rw [heq, hrad.2.2]
      exact hR
  obtain ⟨hl, hu⟩ := physicalCommonDisplacementResidual_sSup_bracket_of_triangles
    μ d R2 L a q U V hμ hd hVU hL hatt htri hpaths
  refine ⟨hl, hu.trans_eq ?_⟩
  change L + (6*μ/d^4) * (h^2/(2*(1+κ))) = L + (3*μ/d^4)*h^2/(1+κ)
  have hn : (1+κ : ℝ) ≠ 0 := by positivity
  have hd0 : d ≠ 0 := ne_of_gt hd
  field_simp [hn, hd0] <;> ring

/-- The universal R109 bound on the same continuous-domain supremum.
It is an optional additional upper bound, under the original safe
pair-segment hypotheses and a supplied displacement radius. -/
theorem physicalCommonDisplacementResidual_sSup_le_R109
    (μ d ε : ℝ) (a q : PhysicalVec3) (U : Set PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hU : U.Nonempty)
    (hε : ∀ v ∈ U, ‖v‖ ≤ ε)
    (href : ∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖a+t • q‖)
    (hshift : ∀ v ∈ U, ∀ t ∈ Set.Icc (0 : ℝ) 1, d ≤ ‖a+v+t • q‖) :
    sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ≤
      (6 * μ / d ^ 4) * ‖q‖ * ε := by
  obtain ⟨p, hp⟩ := hU
  refine csSup_le ⟨_, ⟨p, hp, rfl⟩⟩ ?_
  rintro b ⟨v, hv, rfl⟩
  have h := physicalNewtonianAcceleration_commonDisplacement_le μ d a q v
    hμ hd href (hshift v hv)
  have heq : a+v+q = a+q+v := by abel
  rw [heq] at h
  change _ ≤ (6 * μ / d ^ 4) * ‖q‖ * ε
  exact h.trans (mul_le_mul_of_nonneg_left (hε v hv) (by positivity))

/-- Certified numerical sample intervals and an independent upper bound
may be intersected without losing soundness. The midpoint has a
certified absolute error; the upper endpoint remains the safe bound. -/
theorem certifiedPrecision_intersect_and_midpoint
    (S L ℓ u E B : ℝ)
    (hℓ : ℓ ≤ L) (hu : L ≤ u) (hSL : L ≤ S)
    (hSE : S ≤ L+E) (hSB : S ≤ B) :
    let U := min B (u+E)
    ℓ ≤ S ∧ S ≤ U ∧ U-ℓ ≤ u-ℓ+E ∧
      |S-(ℓ+U)/2| ≤ (U-ℓ)/2 := by
  let U := min B (u+E)
  have hlo : ℓ ≤ S := hℓ.trans hSL
  have hhi : S ≤ U := le_min hSB (hSE.trans (add_le_add hu (le_refl E)))
  have hwidth : U-ℓ ≤ u-ℓ+E := by
    have h := min_le_right B (u+E)
    change U ≤ u+E at h
    linarith
  refine ⟨hlo, hhi, hwidth, ?_⟩
  rw [abs_le]
  constructor <;> linarith

/-- Geometric correction for a side length deflated k times by the
silver ratio. This abbreviation is separate from the selected statement. -/
noncomputable def octagonalPrecisionCorrection (μ d h0 κ : ℝ) (k : ℕ) : ℝ :=
  (3 * μ / d ^ 4) * (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 / (1+κ)

/-- The guaranteed width contracts exactly by the squared deflation
factor from one level to the next, at fixed physical parameters. -/
theorem octagonalPrecisionCorrection_succ (μ d h0 κ : ℝ) (k : ℕ) :
    octagonalPrecisionCorrection μ d h0 κ (k+1) =
      octagonalPrecisionCorrection μ d h0 κ k / (1+Real.sqrt 2)^2 := by
  unfold octagonalPrecisionCorrection
  rw [pow_succ (1 + Real.sqrt 2 : ℝ) k]
  rw [div_mul_eq_div_div h0 ((1 + Real.sqrt 2) ^ k) (1 + Real.sqrt 2)]
  rw [div_pow]
  ring

/-- For every positive tolerance there is a sufficient deflation level.
This controls the geometric width, not the cost or existence of a cover. -/
theorem octagonalPrecisionCorrection_exists_lt
    (μ d h0 κ τ : ℝ) (hμ : 0 ≤ μ) (hd : 0 < d) (hκ : 0 ≤ κ) (hτ : 0 < τ) :
    ∃ k : ℕ, octagonalPrecisionCorrection μ d h0 κ k < τ := by
  let silver : ℝ := 1+Real.sqrt 2
  let C : ℝ := (3*μ/d^4)*h0^2/(1+κ)
  have hsilver : 1 < silver := by
    dsimp only [silver]
    have hs : 0 < Real.sqrt (2 : ℝ) := Real.sqrt_pos.2 (by norm_num)
    linarith
  have hsilverp : 0 < silver := by linarith
  have hsilver2 : 1 < silver^2 := by nlinarith [sq_nonneg (silver-1)]
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (C/τ) hsilver2
  have hk' : C < (silver^2)^k * τ := (div_lt_iff₀ hτ).mp hk
  have hpow : (silver^2)^k = (silver^k)^2 := by
    calc
      _ = silver^(2*k) := (pow_mul silver 2 k).symm
      _ = silver^(k*2) := by rw [Nat.mul_comm 2 k]
      _ = _ := pow_mul silver k 2
  rw [hpow, mul_comm ((silver^k)^2) τ] at hk'
  have hsmall : C / (silver^k)^2 < τ := (div_lt_iff₀ (by positivity)).2 hk'
  have heq : octagonalPrecisionCorrection μ d h0 κ k = C / (silver^k)^2 := by
    change (3*μ/d^4)*(h0/silver^k)^2/(1+κ) = _
    dsimp only [C]
    rw [div_pow]
    ring
  refine ⟨k, ?_⟩
  rw [heq]
  exact hsmall

/-- A finite nonempty set of sampled vertices has an attained maximum.
Thus sample attainment need not be separately supplied for finite covers. -/
theorem physicalCommonDisplacementResidual_octagonal_precision_finite
    (μ d h0 κ : ℝ) (k : ℕ) (a q : PhysicalVec3)
    (U : Set PhysicalVec3) (V : Finset PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hh0 : 0 < h0) (hκ : 0 ≤ κ)
    (hconv : Convex ℝ U) (hVU : (V : Set PhysicalVec3) ⊆ U) (hne : V.Nonempty)
    (hclear : ∀ v ∈ U, d ≤ ‖a+v‖ ∧ d ≤ ‖a+q+v‖)
    (hcover : ∀ p ∈ U, ∃ (x e f : PhysicalVec3) (c s t u : ℝ),
      x ∈ V ∧ x+e ∈ V ∧ x+f ∈ V ∧
      (c = 0 ∨ c = Real.sqrt 2 / 2) ∧ κ ≤ c ∧
      ‖e‖ ^ 2 = (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = c * (h0 / (1 + Real.sqrt 2) ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = p) :
    ∃ v ∈ V,
      (∀ w ∈ V, ‖physicalCommonDisplacementResidual μ a q w‖ ≤
        ‖physicalCommonDisplacementResidual μ a q v‖) ∧
      ‖physicalCommonDisplacementResidual μ a q v‖ ≤
        sSup ((fun w => ‖physicalCommonDisplacementResidual μ a q w‖) '' U) ∧
      sSup ((fun w => ‖physicalCommonDisplacementResidual μ a q w‖) '' U) ≤
        ‖physicalCommonDisplacementResidual μ a q v‖ +
          octagonalPrecisionCorrection μ d h0 κ k := by
  classical
  obtain ⟨v,hv,hmax⟩ := Finset.exists_max_image V
    (fun w => ‖physicalCommonDisplacementResidual μ a q w‖) hne
  refine ⟨v,hv,hmax,?_⟩
  exact physicalCommonDisplacementResidual_octagonal_precision μ d h0 κ
    ‖physicalCommonDisplacementResidual μ a q v‖ k a q U (V : Set PhysicalVec3)
    hμ hd hh0 hκ hconv hVU hclear hmax ⟨v,hv,rfl⟩ hcover

/-- If suitable covers are supplied at every scale, an arbitrarily
narrow certified interval exists. The upper endpoint can also be
intersected with any independently justified upper bound B. -/
theorem octagonalPrecision_exists_certified_interval
    (μ d h0 κ S B τ : ℝ) (L : ℕ → ℝ)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hκ : 0 ≤ κ) (hτ : 0 < τ)
    (hB : S ≤ B)
    (hbracket : ∀ k : ℕ, L k ≤ S ∧
      S ≤ L k + octagonalPrecisionCorrection μ d h0 κ k) :
    ∃ k : ℕ, let U := min B (L k + octagonalPrecisionCorrection μ d h0 κ k)
      L k ≤ S ∧ S ≤ U ∧ U-L k < τ ∧
      |S-(L k+U)/2| < τ/2 := by
  obtain ⟨k,hk⟩ := octagonalPrecisionCorrection_exists_lt μ d h0 κ τ hμ hd hκ hτ
  obtain ⟨hl,hu⟩ := hbracket k
  have h := certifiedPrecision_intersect_and_midpoint S (L k) (L k) (L k)
    (octagonalPrecisionCorrection μ d h0 κ k) B (le_refl _) (le_refl _) hl hu hB
  let U := min B (L k + octagonalPrecisionCorrection μ d h0 κ k)
  change L k ≤ S ∧ S ≤ U ∧ U-L k ≤ L k-L k+octagonalPrecisionCorrection μ d h0 κ k ∧
    |S-(L k+U)/2| ≤ (U-L k)/2 at h
  refine ⟨k,h.1,h.2.1,?_,?_⟩
  · linarith [h.2.2.1]
  · linarith [h.2.2.1,h.2.2.2]

/-- Every strictly conservative previous bound can eventually be
improved, conditional on brackets at every deflation scale. This
is a strict reduction of the upper bound itself, not just its width. -/
theorem octagonalPrecision_eventually_improves_bound
    (μ d h0 κ S B : ℝ) (L : ℕ → ℝ)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hκ : 0 ≤ κ) (hSB : S < B)
    (hbracket : ∀ k : ℕ, L k ≤ S ∧
      S ≤ L k + octagonalPrecisionCorrection μ d h0 κ k) :
    ∃ k : ℕ, S ≤ L k + octagonalPrecisionCorrection μ d h0 κ k ∧
      L k + octagonalPrecisionCorrection μ d h0 κ k < B := by
  obtain ⟨k,hk⟩ := octagonalPrecisionCorrection_exists_lt μ d h0 κ
    (B-S) hμ hd hκ (sub_pos.mpr hSB)
  exact ⟨k,(hbracket k).2,by linarith [(hbracket k).1]⟩

/-- Angle-parametric extension of the circumradius argument. The common
scale and angle bound replace the specific silver-ratio prototiles. -/
theorem physicalCommonDisplacementResidual_selfSimilar_cos_precision
    (μ d h0 θmax scale L : ℝ) (k : ℕ) (a q : PhysicalVec3) (U V : Set PhysicalVec3)
    (hμ : 0 ≤ μ) (hd : 0 < d) (hh0 : 0 < h0) (hθmax : 0 ≤ θmax) (hθupper : θmax ≤ Real.pi / 2)
    (hscale : 1 < scale)
    (hconv : Convex ℝ U) (hVU : V ⊆ U)
    (hclear : ∀ v ∈ U, d ≤ ‖a+v‖ ∧ d ≤ ‖a+q+v‖)
    (hL : ∀ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ ≤ L)
    (hatt : ∃ v ∈ V, ‖physicalCommonDisplacementResidual μ a q v‖ = L)
    (hcover : ∀ p ∈ U, ∃ (x e f : PhysicalVec3) (θ s t u : ℝ),
      x ∈ V ∧ x+e ∈ V ∧ x+f ∈ V ∧
      0 ≤ θ ∧ θ ≤ θmax ∧
      ‖e‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = Real.cos θ * (h0 / scale ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = p) :
    L ≤ sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ∧
    sSup ((fun v => ‖physicalCommonDisplacementResidual μ a q v‖) '' U) ≤
      L + (3 * μ / d ^ 4) * (h0 / scale ^ k) ^ 2 / (1+Real.cos θmax) := by
  have hcos : 0 ≤ Real.cos θmax := Real.cos_nonneg_of_neg_pi_div_two_le_of_le
    (by linarith [Real.pi_pos]) hθupper
  let h : ℝ := h0 / scale ^ k
  let R2 : ℝ := h ^ 2 / (2 * (1+Real.cos θmax))
  have hpaths : ∀ p ∈ U, ∀ v ∈ V, ∀ t ∈ Set.Icc (0 : ℝ) 1,
      d ≤ ‖a + p + t • (v-p)‖ ∧ d ≤ ‖a+q+p+t • (v-p)‖ := by
    intro p hp v hv t ht
    have hpv : p + (v-p) ∈ U := by
      have heq : p+(v-p) = v := by abel
      rw [heq]
      exact hVU hv
    have htU : p + t • (v-p) ∈ U := hconv.add_smul_mem hp hpv ht
    have hsafe := hclear _ htU
    constructor
    · simpa only [add_assoc] using hsafe.1
    · simpa only [add_assoc] using hsafe.2
  have htri : ∀ p ∈ U, ∃ x ∈ V, ∃ y ∈ V, ∃ z ∈ V,
      ∃ (o : PhysicalVec3) (s t u : ℝ),
        0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧ s • x + t • y + u • z = p ∧
          ‖x-o‖ ^ 2 ≤ R2 ∧ ‖y-o‖ ^ 2 ≤ R2 ∧ ‖z-o‖ ^ 2 ≤ R2 := by
    intro p hp
    obtain ⟨x, e, f, θ, s, t, u, hx, hxe, hxf, hθ, hθle,
      he, hf, hef, hs, ht, hu, hsum, hmean⟩ := hcover p hp
    let c : ℝ := Real.cos θ
    have hκc : Real.cos θmax ≤ c :=
      Real.cos_le_cos_of_nonneg_of_le_pi hθ (by linarith [Real.pi_pos]) hθle
    have hc : 0 < 1+c := by linarith
    let o : PhysicalVec3 := (1 / (2 * (1+c)) : ℝ) • (e+f)
    have hrad := physicalEqualLegTriangle_circumradius_sq e f (h ^ 2) c hc he hf hef
    change ‖o‖ ^ 2 = h ^ 2 / (2*(1+c)) ∧
      ‖e-o‖ ^ 2 = h ^ 2 / (2*(1+c)) ∧
      ‖f-o‖ ^ 2 = h ^ 2 / (2*(1+c)) at hrad
    have hR : h ^ 2 / (2*(1+c)) ≤ R2 := by
      dsimp only [R2]
      exact div_le_div_of_nonneg_left (sq_nonneg h) (by linarith) (by linarith)
    refine ⟨x, hx, x+e, hxe, x+f, hxf, x+o, s, t, u, hs, ht, hu, hsum, hmean, ?_, ?_, ?_⟩
    · have h0e : x - (x+o) = -o := by abel
      rw [h0e, norm_neg, hrad.1]
      exact hR
    · have heq : x+e-(x+o) = e-o := by abel
      rw [heq, hrad.2.1]
      exact hR
    · have heq : x+f-(x+o) = f-o := by abel
      rw [heq, hrad.2.2]
      exact hR
  obtain ⟨hl, hu⟩ := physicalCommonDisplacementResidual_sSup_bracket_of_triangles
    μ d R2 L a q U V hμ hd hVU hL hatt htri hpaths
  refine ⟨hl, hu.trans_eq ?_⟩
  change L + (6*μ/d^4) * (h^2/(2*(1+Real.cos θmax))) = L + (3*μ/d^4)*h^2/(1+Real.cos θmax)
  have hn : (1+Real.cos θmax : ℝ) ≠ 0 := by positivity
  have hd0 : d ≠ 0 := ne_of_gt hd
  field_simp [hn, hd0] <;> ring

/-- Actual differential acceleration of two reference positions subject
to the same displacement, with the source at the coordinate origin. -/
noncomputable def physicalDifferentialAcceleration
    (μ_s : ℝ) (x₁ x₂ δ : PhysicalVec3) : PhysicalVec3 :=
  physicalNewtonianAcceleration μ_s (x₂ + δ) -
    physicalNewtonianAcceleration μ_s (x₁ + δ)

/-- Certified precision of the Newtonian differential-acceleration residual
on a supplied self-similar-scale triangular covering. Angles are in radians.
The finite sample maximum L_k is defined, not assumed. The common side at
level k is h0 / scale^k; no existence of a covering is asserted. -/
theorem physicalDifferentialAcceleration_selfSimilar_precision
    (μ_s d h0 θmax scale : ℝ) (k : ℕ) (x₁ x₂ : PhysicalVec3)
    (D : Set PhysicalVec3) (V_k : Finset PhysicalVec3)
    (hμ : 0 ≤ μ_s) (hd : 0 < d) (hh0 : 0 < h0)
    (hθmax : 0 ≤ θmax) (hθupper : θmax ≤ Real.pi / 2)
    (hscale : 1 < scale)
    (hconv : Convex ℝ D) (hV : (V_k : Set PhysicalVec3) ⊆ D)
    (hne : V_k.Nonempty)
    (href : d ≤ ‖x₁‖ ∧ d ≤ ‖x₂‖)
    (hclear : ∀ δ ∈ D, d ≤ ‖x₁+δ‖ ∧ d ≤ ‖x₂+δ‖)
    (hcover : ∀ δ ∈ D, ∃ (x e f : PhysicalVec3) (θ s t u : ℝ),
      x ∈ V_k ∧ x+e ∈ V_k ∧ x+f ∈ V_k ∧
      0 ≤ θ ∧ θ ≤ θmax ∧
      ‖e‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = Real.cos θ * (h0 / scale ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = δ) :
    let F := physicalDifferentialAcceleration μ_s x₁ x₂
    let E := fun δ : PhysicalVec3 => ‖F δ - F 0‖
    let L_k := sSup (E '' (V_k : Set PhysicalVec3))
    let S := sSup (E '' D)
    let U_k := L_k + 3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k))
    L_k ≤ S ∧ S ≤ U_k := by
  classical
  let F := physicalDifferentialAcceleration μ_s x₁ x₂
  let E := fun δ : PhysicalVec3 => ‖F δ - F 0‖
  let q := x₂-x₁
  let G := physicalCommonDisplacementResidual μ_s x₁ q
  have hq : x₁+q = x₂ := by dsimp only [q]; abel
  have hEG : E = fun δ => ‖G δ‖ := by
    funext δ
    dsimp only [E, F, G, physicalDifferentialAcceleration,
      physicalCommonDisplacementResidual]
    simp only [hq, add_zero]
  obtain ⟨v,hv,hmax⟩ := Finset.exists_max_image V_k E hne
  have hmem : E v ∈ E '' (V_k : Set PhysicalVec3) := ⟨v,hv,rfl⟩
  have hbound : ∀ b ∈ E '' (V_k : Set PhysicalVec3), b ≤ E v := by
    rintro b ⟨w,hw,rfl⟩
    exact hmax w hw
  have hL : sSup (E '' (V_k : Set PhysicalVec3)) = E v :=
    le_antisymm (csSup_le ⟨_,hmem⟩ hbound)
      (le_csSup ⟨_,hbound⟩ hmem)
  have hsafe : ∀ δ ∈ D, d ≤ ‖x₁+δ‖ ∧ d ≤ ‖x₁+q+δ‖ := by
    intro δ hδ
    rw [hq]
    exact hclear δ hδ
  have hmaxG : ∀ w ∈ (V_k : Set PhysicalVec3), ‖G w‖ ≤ E v := by
    intro w hw
    calc
      ‖G w‖ = E w := (congrFun hEG w).symm
      _ ≤ E v := hmax w hw
  have hattG : ∃ w ∈ (V_k : Set PhysicalVec3), ‖G w‖ = E v :=
    ⟨v,hv,(congrFun hEG v).symm⟩
  obtain ⟨hl,hu⟩ := physicalCommonDisplacementResidual_selfSimilar_cos_precision
    μ_s d h0 θmax scale (E v) k x₁ q D (V_k : Set PhysicalVec3)
    hμ hd hh0 hθmax hθupper hscale hconv hV hsafe hmaxG hattG hcover
  have himage : E '' D = (fun w => ‖G w‖) '' D := congrArg (fun f => f '' D) hEG
  have hl' : E v ≤ sSup (E '' D) := by
    rw [himage]
    exact hl
  have hu' : sSup (E '' D) ≤ E v +
      (3*μ_s/d^4)*(h0/scale^k)^2/(1+Real.cos θmax) := by
    rw [himage]
    exact hu
  have heq : (3*μ_s/d^4)*(h0/scale^k)^2/(1+Real.cos θmax) =
      3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k)) := by
    have hc : 0 ≤ Real.cos θmax := Real.cos_nonneg_of_neg_pi_div_two_le_of_le
      (by linarith [Real.pi_pos]) hθupper
    have hn : (1+Real.cos θmax : ℝ) ≠ 0 := by positivity
    have hs : scale ≠ 0 := by linarith
    have hd0 : d ≠ 0 := ne_of_gt hd
    have hpow : scale^(2*k) = (scale^k)^2 := by
      rw [Nat.mul_comm 2 k, pow_mul]
    rw [hpow, div_pow]
    field_simp [hn, hs, hd0] <;> ring
  change sSup (E '' (V_k : Set PhysicalVec3)) ≤ sSup (E '' D) ∧
    sSup (E '' D) ≤ sSup (E '' (V_k : Set PhysicalVec3)) +
      3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k))
  rw [hL]
  exact ⟨hl',hu'.trans_eq (congrArg (fun z : ℝ => E v + z) heq)⟩

/-- A supplied family of geometrically similar-scale coverings of the
same admitted region certifies the supremum at every level. The interval
width is exactly the geometric correction, contracts by scale^(-2), and
can be made smaller than any positive prescribed tolerance.
This does not construct the covers or imply nested endpoints. -/
theorem physicalDifferentialAcceleration_selfSimilar_contraction
    (μ_s d h0 θmax scale : ℝ) (x₁ x₂ : PhysicalVec3)
    (D : Set PhysicalVec3) (V : ℕ → Finset PhysicalVec3)
    (hμ : 0 ≤ μ_s) (hd : 0 < d) (hh0 : 0 < h0)
    (hθmax : 0 ≤ θmax) (hθupper : θmax ≤ Real.pi / 2)
    (hscale : 1 < scale)
    (hconv : Convex ℝ D)
    (hV : ∀ k, (V k : Set PhysicalVec3) ⊆ D)
    (hne : ∀ k, (V k).Nonempty)
    (href : d ≤ ‖x₁‖ ∧ d ≤ ‖x₂‖)
    (hclear : ∀ δ ∈ D, d ≤ ‖x₁+δ‖ ∧ d ≤ ‖x₂+δ‖)
    (hcover : ∀ k : ℕ, ∀ δ ∈ D, ∃ (x e f : PhysicalVec3) (θ s t u : ℝ),
      x ∈ V k ∧ x+e ∈ V k ∧ x+f ∈ V k ∧
      0 ≤ θ ∧ θ ≤ θmax ∧
      ‖e‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ‖f‖ ^ 2 = (h0 / scale ^ k) ^ 2 ∧
      ⟪e, f⟫_ℝ = Real.cos θ * (h0 / scale ^ k) ^ 2 ∧
      0 ≤ s ∧ 0 ≤ t ∧ 0 ≤ u ∧ s+t+u = 1 ∧
      s • x + t • (x+e) + u • (x+f) = δ) :
    let F := physicalDifferentialAcceleration μ_s x₁ x₂
    let E := fun δ : PhysicalVec3 => ‖F δ - F 0‖
    let L := fun k : ℕ => sSup (E '' (V k : Set PhysicalVec3))
    let S := sSup (E '' D)
    let U := fun k : ℕ => L k + 3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k))
    (∀ k, L k ≤ S ∧ S ≤ U k) ∧
    (∀ k : ℕ, U (k+1)-L (k+1) = (U k-L k)/scale^2) ∧
    (∀ τ : ℝ, 0 < τ → ∃ k : ℕ, U k-L k < τ) := by
  let F := physicalDifferentialAcceleration μ_s x₁ x₂
  let E := fun δ : PhysicalVec3 => ‖F δ - F 0‖
  let L := fun k : ℕ => sSup (E '' (V k : Set PhysicalVec3))
  let S := sSup (E '' D)
  let C := 3*μ_s*h0^2/(d^4*(1+Real.cos θmax))
  let U := fun k : ℕ => L k + 3*μ_s*h0^2/(d^4*(1+Real.cos θmax)*scale^(2*k))
  have hwidth : ∀ k : ℕ, U k-L k = C/scale^(2*k) := by
    intro k
    dsimp only [U, C]
    rw [add_sub_cancel_left, div_mul_eq_div_div]
  refine ⟨?_,?_,?_⟩
  · intro k
    exact physicalDifferentialAcceleration_selfSimilar_precision
      μ_s d h0 θmax scale k x₁ x₂ D (V k)
      hμ hd hh0 hθmax hθupper hscale hconv (hV k) (hne k) href hclear (hcover k)
  · intro k
    change U (k+1)-L (k+1) = (U k-L k)/scale^2
    rw [hwidth, hwidth]
    have hn : 2*(k+1) = 2*k+2 := by omega
    rw [hn, pow_add, div_mul_eq_div_div]
  · intro τ hτ
    have hs : 0 < scale := by linarith
    have hs2 : 1 < scale^2 := by nlinarith [sq_nonneg (scale-1)]
    obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (C/τ) hs2
    have hh : C < (scale^2)^k * τ := (div_lt_iff₀ hτ).mp hk
    refine ⟨k,?_⟩
    change U k-L k < τ
    rw [hwidth, pow_mul]
    apply (div_lt_iff₀ (by positivity)).2
    simpa only [mul_comm] using hh

end AsteroidPairs
