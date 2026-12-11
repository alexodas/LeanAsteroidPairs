## M007 — Explanatory figures for the four selected Newtonian geometry theorems

[Return to the fourth principal result](../README.md#114-sharp-minimum-enclosing-balls-for-newtonian-acceleration-images-and-exact-collinear-differential-error-maxima) · [Full mathematical detail](newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors)

These figures support the four statements selected in the [M007 v3 editorial package](../palomar/newtonian-enclosing-balls-and-differential-maxima-v3/formalization.yaml). They accompany the consolidated Chapter 1 scientific account. They are not additional independently checked theorems. All figures use the Euclidean norm and a point source at the origin.

For the geometric plots, a plane containing the relevant nominal radial directions is displayed. The three-dimensional positional ball maps under the radial Newtonian field g(y) = −μ y/‖y‖³; a meridional section of the image is computed by mapping the circular boundary. Indeed the radial map is one-to-one away from zero, with continuous inverse, and preserves each radial line and plane. The filled plots are therefore image sections, not a presumption of a ball or convexity. Parameter values are illustrative (μ = 1 in consistent units); plots and labels are evaluated in floating point and are not numerical interval certificates. All formal claims refer to the exact Lean statements.

### 1. Theorem 1 — Exact image and enclosing ball

![T1 — image and minimum ball](figures/m007/theorem1-acceleration-image.svg)

**Figure 1.** The actual acceleration image is the teal meridional section; the dashed circle is the minimum enclosing sphere section. A non-spherical image may have a spherical minimum enclosure.

For r = 3 and ε = 1, k = 8, C = −10n/64 and ρ = 6/64 when μ = 1. The endpoint accelerations are −n/4 and −n/16; their separation is 3/16 = 2ρ. The scales of the two spaces are deliberately different.

### 2. Theorem 1 — Minimum radius and unique center

![T1 — center penalty](figures/m007/theorem1-center-penalty.svg)

**Figure 2.** The two antipodal contact accelerations enforce the quadratic center penalty. The orange ball passes through both contacts; it is not asserted to enclose the full acceleration image. The displayed perpendicular displacement is illustrative; the inequality applies to every candidate center.

Write a₋ = C−ρn and a₊ = C+ρn. Averaging the squared distances from a₋ and a₊ to Z yields ρ²+‖C−Z‖². If both contacts belong to a candidate ball with radius s, the average is at most s². The result also applies to a singleton with ρ = 0.

### 3. Theorem 2 — Strict gap and radial contacts

![T2 — strict interior gap](figures/m007/theorem2-contact-gap.svg)

**Figure 3.** The curve is the minimum normalized squared gap at each radial distance for the illustrative parameters. All intermediate distances have strictly positive gap, whereas the two radial endpoints have zero gap.

For fixed R = ‖y‖, admissibility gives 2⟨x,y⟩ ≥ R²+k. The largest distance from g(y) to C occurs when equality holds, which is on the positional sphere. In the displayed example put a = (R²+k)/(2r) and Cmag = −C·n. The gap curve is [ρ²−(1/R⁴+Cmag²−2Cmag a/R³)]/ρ² for μ = 1. Strictness on the open radial interval follows from the factorization in [Appendix A.2](newtonian-enclosing-balls-scientific-details.md#a2-algebraic-certificate-and-strict-interior-inequality), not from the plotted samples.

### 4. Theorem 3 — Exact collinear equality

![T3 — equality and strictness](figures/m007/theorem3-collinear-classification.svg)

**Figure 4.** Filled regions are true meridional error-image sections, with dashed enclosing circles. In collinear cases the two outer-ball extremizers coincide with radial contacts. In the noncollinear panel the outer-ball extremizers are not in the true images; the dashed green segment is not a claimed attainable error.

Each error image Aᵢ = g(yᵢ)−g(xᵢ) lies in a ball with center −bᵢnᵢ and radius ρᵢ. The green segment joins the farthest pair of points of the two outer balls. In the same-ray case, the difference between their centers has magnitude |b₁−b₂|; in the opposite-ray case it is b₁+b₂. In the noncollinear case, positive radii and positive shifts force failure of the required contact alignment. Compactness supplies a maximum, so its strict inequality is not merely pointwise. The illustration uses a right angle in the noncollinear case; the theorem holds for every noncollinear pair.

### 5. Theorem 4 — Four contact combinations

![T4 — four radial contact pairs](figures/m007/theorem4-four-contact-pairs.svg)

**Figure 5.** The four arrows connect the four admissible radial contact combinations. Their largest norm is L. Numerical labels use floating-point evaluation in illustrative scaled acceleration units.

For each body, inward and outward errors are Aᵢ⁻ = −(ρᵢ+bᵢ)nᵢ and Aᵢ⁺ = (ρᵢ−bᵢ)nᵢ. Each of the four pairs belongs to the full product; consequently its norm cannot exceed the maximum S. L is their largest norm, not an asserted exact maximum at a general angle.

### 6. Theorem 4 — Chord geometry and interval

![T4 — chord geometry and certified enclosure](figures/m007/theorem4-chords-and-enclosure.svg)

**Figure 6.** The unit-vector sum and difference define the two half-chords. The interval displays only the proven order of bounds; the unknown maximum S is not placed quantitatively.

Let c = ‖n₁+n₂‖/2, t = ‖n₁−n₂‖/2, Q = ρ₁+ρ₂+|b₁−b₂| and d = 2 min(b₁,b₂)t. The theorem gives Qc ≤ L ≤ S ≤ U ≤ Q+d. If n₁+n₂ ≠ 0, then c > 0 and the stated relative-width estimate follows. The sum and difference chords are geometric objects; the theorem does not require an explicit trigonometric identity in Lean.

### 7. Theorem 4 — Relative-width illustration

![T4 — quantitative illustration](figures/m007/theorem4-relative-width.svg)

**Figure 7.** Formula-based numerical illustration for fixed radial parameters. The solid curve is the calculated relative width of the enclosure, not the relative error of an estimated S; the dashed curve is its analytic upper bound. Values are not interval-certified.

The plotted data evaluate the exact definitions of L and U for r₁ = r₂ = 3, ε₁ = 1 and ε₂ = 0.65. Directions are parameterized by n₁ = (1,0,0) and n₂ = (cos θ,sin θ,0), in degrees on the horizontal axis. Both widths are zero at alignment; the curve is not a proof of monotonicity or a bound on the actual error of an estimated S. The proved analytic bound holds for every non-opposite pair under the theorem's hypotheses. The plot is a floating-point illustration, not a certified optimization or an empirical orbital prediction.

**Formal references.** `AsteroidPairs.physicalNewtonianAccelerationBall_sharp`, `AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff`, `AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification`, and `AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure` · [Lean source](../AsteroidPairs/NewtonianEnclosingBall.lean). See [§1.2.11](main-result-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) for the supporting declarations and [Chapter 4](building-and-verification.md#432-historical-verification-record) for exact verification evidence.
