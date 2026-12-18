## 1.2.11. Exact Newtonian acceleration image geometry and independent differential errors

[Back to Chapter 1.2](main-result-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) · [Principal scientific result](../README.md#114-sharp-minimum-enclosing-balls-for-newtonian-acceleration-images-and-exact-collinear-differential-error-maxima)

This chapter provides the full plain-English mathematical account of the M007 first theorem block. It retains all acquired single-body, two-body, topological and scalar supporting results, including the exact hypotheses and proof principles not needed in a first reading of the principal result. All 39 theorem declarations are indexed in §1.2.11 and explained at the end of this file. The four selected statements passed NanoDa and con-ron comparison together in the immutable v2 and editorial v3 packages and were registered together on 18 December 2026 as [PALOMAR-2026-12-18-000170 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-18-000170&version=1); see [§4.3.5](building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima) for the exact pinned revision and evidence. The other declarations have recorded Lean compilation, not a claim of separate statement selection or individual registration. The original [development narrative](https://github.com/alexodas/LeanAsteroidPairs/blob/55d7686f0461b621f460972305a9145c6c9c4ae3/docs/work-in-progress.md) preserves the earlier chronological stages. This scientific account supersedes that temporary narrative, not the original code or verification evidence.

### A. Physical Euclidean setting and the exact nonlinear image

The real physical space is PhysicalVec3 = EuclideanSpace ℝ (Fin 3). The Euclidean norm of a vector u is the square root of the sum of the squares of its three coordinates; ⟨u,v⟩ is the real Euclidean inner product. Write B(x,ε) for the closed ball of radius ε about x. For μ=GMₛ, where G is the gravitational constant and Mₛ is the source mass, the exact source-relative point-source acceleration at y≠0 is g(y)=−μy/‖y‖³. The Lean definition is totalized at zero, but all positional-ball results used physically have a strict clearance condition. We neither integrate an orbit nor impose a common displacement or coplanar trajectory.

Let x≠0, r=‖x‖, n=x/r, 0≤ε<r, k=r²−ε². Then r>0, k>0 and ‖n‖=1. For y∈B(x,ε) put R=‖y‖ and t=⟨y,x⟩. The triangle inequality and reverse-triangle inequality imply 0<r−ε≤R≤r+ε. Expanding the positional inequality yields

    R²+r²−2t = ‖y−x‖² ≤ ε²,
    2t ≥ R²+k.

No angle is required. The source is not in the ball: if y=0 were allowed then r≤ε, contradicting clearance. Each vector y is therefore eligible for the physical Newtonian formula.

#### A.1. Derivation of the center and radius

The radial endpoint positions y₋=(r−ε)n and y₊=(r+ε)n lie on the positional sphere (coincident for ε=0). The radial formula is g(Rn)=−(μ/R²)n for positive R and unit n. The midpoint of the two endpoint accelerations is

    C = −(μ/2)[1/(r−ε)² + 1/(r+ε)²]n
      = −μ(r²+ε²)n/k².

Their half-difference magnitude for μ≥0 is

    ρ = (μ/2)[1/(r−ε)² − 1/(r+ε)²]
      = 2μrε/k².

Equivalently C=−μ(r²+ε²)x/(r k²), which is the form used by the Lean definition newtonianAccelerationBallCenter. The radius is newtonianAccelerationBallRadius. All denominator powers are safe because r−ε>0. The endpoint vectors are exactly C−ρn and C+ρn, identities valid algebraically also for real μ without a sign restriction (the radius is a nonnegative radius only for μ≥0).

The two endpoint values explain the candidate geometry but do not by themselves establish inclusion. An arbitrary nonlinear image can bulge outside the ball determined by two opposite radial values. The next inequality rules that out for this particular field.

#### A.2. Algebraic certificate and strict interior inequality

For μ>0 expand the squared norm using the inner product and n=x/r:

    ‖g(y)−C‖²
      = μ²/R⁴ + μ²(r²+ε²)²/k⁴
        − 2μ²(r²+ε²)t/(r k² R³).

Subtract ρ². The identity (r²+ε²)²−4r²ε²=k² gives

    ‖g(y)−C‖²−ρ²
      = μ²/R⁴ + μ²/k²
        − 2μ²(r²+ε²)t/(r k² R³).

Multiplying by the positive quantity r k² R⁴/μ² produces

    P = r k² + r R⁴ − 2(r²+ε²)Rt.

The admissibility inequality 2t≥R²+k and positivity of (r²+ε²)R give

    P ≤ r k²+rR⁴−(r²+ε²)R(R²+k)
      = (r−ε−R)(r+ε−R)(rR²+kR+rk).

This exact factorization is the scalar certificate. Since R is between r−ε and r+ε, the first factor is nonpositive and the second nonnegative. The last factor is positive. Consequently P≤0, which implies ‖g(y)−C‖≤ρ when μ>0. If μ=0, the field, center and radius vanish and inclusion is immediate. The formal non-strict and strict bounds use sign-safe squared-norm algebra; division by μ is not required in the zero-field case.

If μ>0 and r−ε<R<r+ε, the product is strictly negative. Thus ‖g(y)−C‖<ρ. This is stronger than an upper bound based only on the radial distance or Jacobian norm. It rules out all contacts at interior radial values, even if y is on the physical sphere in a nonradial direction.

At fixed R, the maximum squared distance to C occurs when t takes its smallest allowed value (R²+k)/2. That value is attainable on the positional sphere in the meridional plane: take the projection onto n equal to (R²+k)/(2r) and the transverse magnitude equal to the nonnegative square root of R² minus the squared projection. Feasibility follows from (r−ε)≤R≤(r+ε); the numerator after clearing the denominator is [(r+ε)²−R²][R²−(r−ε)²]≥0. This explains the envelope plotted in the [contact-gap figure](m007-explanatory-figures.md#3-theorem-2--strict-gap-and-radial-contacts). The plot illustrates the exact factorization, not its proof. The envelope construction is explanatory mathematics; the selected theorem is the exact contact iff, not a separate formalized envelope algorithm.

#### A.3. Equality at the radial endpoints

For positive R and unit n,m write y=Rm. The physical radial-distance identity already established in the research programme is

    ‖Rm−rn‖² = (R−r)² + Rr‖m−n‖².

It follows by expanding the Euclidean squared distance and ‖m−n‖². If R equals r−ε or r+ε, its first term is ε². Admissibility forces the other nonnegative term to be zero. Because Rr>0, this implies m=n. The strict interior result therefore forces the only possible sphere contacts to be y₋ or y₊, and the explicit endpoint vector identities show that both attain contact. This establishes the iff under μ>0, including the coincident endpoints when ε=0. At positive uncertainty and μ=0 every y maps to zero, so contact at only two positions is false; the positivity assumption is substantive.

#### A.4. Diameter, minimality and unique center

For any two admissible y,z, the triangle inequality about C gives ‖g(y)−g(z)‖≤2ρ, and the two radial endpoints realize equality. This proves the diameter as a maximum, rather than leaving attainment of a supremum implicit.

Let Z be any acceleration-space vector and s any real bound satisfying ‖C−ρn−Z‖≤s and ‖C+ρn−Z‖≤s. Those inequalities already imply s≥0. Squaring, adding and dividing by two gives

    ρ²+‖C−Z‖² ≤ s².

The identity follows because the cross terms −2ρ⟨C−Z,n⟩ and +2ρ⟨C−Z,n⟩ cancel and ‖n‖=1. The proof does not depend on the Newtonian field once the contacts are known. Any ball containing the acceleration image has both contacts, so the bound applies. Since ρ≥0, s≥ρ, and s=ρ implies ‖C−Z‖=0, hence Z=C. The penalty is a necessary restriction on any alternative enclosing center, not a sufficient test for inclusion of all points. The explicitly constructed ball already satisfies inclusion, so this is a minimum and a unique one. If ρ=0, any ball of radius zero containing the singleton must have center C. The selected wrapper combines these properties and both diameter assertions; no assumption of image convexity is used.

### B. Individual acceleration errors and translation of the optimal ball

At x=rn, the nominal field is g(x)=−μn/r². For A=g(y)−g(x), translating the whole image by the fixed vector −g(x) preserves its Euclidean geometry. The minimum enclosing center becomes

    C−g(x) = −μ[(r²+ε²)/k²−1/r²]n = −bn,
    b = με²(3r²−ε²)/(r² k²).

The second equality follows from r²(r²+ε²)−k²=3r²ε²−ε⁴. With μ≥0, r>ε≥0, b≥0; positive μ and ε imply b>0 because 3r²−ε²>0. The exact translated enclosure is ‖A+bn‖≤ρ. At y₋ and y₊ the individual errors are

    A⁻=−(ρ+b)n,      A⁺=(ρ−b)n.

Their centered versions are −ρn and +ρn. If μ>0 and an admissible A lies on the enclosing sphere, the contact characterization from A.3 says its centered vector is one of these two radial vectors; there is no assertion that all errors are radial.

For positive parameters, dividing b by ρ gives

    b/ρ = ε(3r²−ε²)/(2r³).

The numerator is positive, and the difference between denominator and numerator is

    2r³−ε(3r²−ε²) = (r−ε)²(2r+ε) > 0.

Thus 0<b<ρ. The inward error has magnitude ρ+b; the outward magnitude is ρ−b>0. In particular b/ρ is dimensionless, and with η=ε/r it is η(3−η²)/2. This expression tends to zero with η and is less than one for 0<η<1. The exact ratio and strict inequality are Lean declarations, not just small-ε intuition.

A useful direct consequence is the exact individual worst-case norm M=ρ+b: the triangle inequality gives ‖A‖≤ρ+b, and y₋ attains this bound. In scalar form M=μ[(r−ε)^(−2)−r^(−2)]. For μ>0 and ε>0, equality forces a centered contact and alignment with the inward shift; thus the inward endpoint is the unique maximizer of the individual error norm. This last uniqueness is an elementary consequence of the acquired contact theorem, not an additional indexed Lean declaration. For μ=0 or ε=0 the individual error is zero. The radial-contact identities also hold algebraically for arbitrary μ, but the ball-radius interpretations assume nonnegative μ.

### C. Differential error, compact maximum and exact equality cases

Let xᵢ=rᵢnᵢ with unit nᵢ, and define Kᵢ=B(xᵢ,εᵢ) where 0≤εᵢ<rᵢ. The actual yᵢ range over Kᵢ. Use one common nonnegative source parameter μ, except where the continuity statement explicitly allows arbitrary real μ. Define

    D(y₁,y₂) = [g(y₂)−g(x₂)]−[g(y₁)−g(x₁)],
    Aᵢ = g(yᵢ)−g(xᵢ),
    vᵢ = Aᵢ+bᵢnᵢ,
    H = b₁n₁−b₂n₂.

The Lean definition physicalIndependentDifferentialAccelerationError is D and takes nominal and actual positions separately. Its name does not assert a probability distribution. For any admissible pair, even a correlated pair, D=v₂−v₁+H and ‖vᵢ‖≤ρᵢ; hence

    ‖D‖ ≤ ‖v₂−v₁‖+‖H‖
         ≤ ‖v₂‖+‖v₁‖+‖H‖
         ≤ ρ₁+ρ₂+‖H‖ = U.

The function newtonianDifferentialErrorUpper defines U. Unlike the independent triangle bound M₁+M₂, it retains the direction of H. The vector norm can also be evaluated as √(b₁²+b₂²−2b₁b₂⟨n₁,n₂⟩) using the Euclidean inner product. This scalar rewriting is explanatory; the formal selected statement uses the norm itself.

#### C.1. Why an actual maximum exists

Both Kᵢ are nonempty because εᵢ≥0 and the nominal points belong to them. They are closed and bounded in finite-dimensional Euclidean space, hence compact. The strict clearance excludes zero, and the field is continuous on each ball because it is a scalar-vector expression built from continuous functions with a nonzero denominator. The norm of D is continuous on K₁×K₂: compose the two field restrictions with the continuous projections of the product, subtract their constant nominal values, subtract the resulting vectors, and apply the continuous norm. The product is compact and nonempty. The extreme-value theorem supplies y₁*,y₂* in it such that every admissible pair has error norm at most the value at (y₁*,y₂*). Thus

    S = max_(y₁∈K₁, y₂∈K₂) ‖D(y₁,y₂)‖

is attained, including zero uncertainty and even for arbitrary real μ as a continuity statement. This existence does not rely on uniqueness or any numerical optimizer.

The formal development separates the topology from the Newtonian specialization. The abstract product-continuity and maximum lemmas allow an arbitrary topological domain E, an arbitrary normed additive commutative target group V, two compact nonempty sets s,t, a field continuous on each, and arbitrary fixed target vectors a,b. The continuous objective is ‖(g(p₂)−b)−(g(p₁)−a)‖ on the product. This makes the compactness argument reusable. Separate physical lemmas establish source avoidance, properness/compactness of Euclidean closed balls, ball membership equivalence and continuity on them. All are preserved in the indexed supporting declarations. No uniform compactness of trajectories over time is inferred.

#### C.2. Necessary equality condition

Assume now μ>0 and εᵢ>0, so ρᵢ>0. If an admissible pair satisfies ‖D‖=U, the entire inequality chain in C must be equalities. In particular ‖vᵢ‖=ρᵢ and ‖v₂−v₁‖=ρ₁+ρ₂. By the contact theorem, write vᵢ=ρᵢmᵢ where mᵢ=±nᵢ. To see the consequence of equality, for positive a,b and unit m,n use

    ‖am−bn‖²=(a−b)²+ab‖m−n‖².

If ‖am−bn‖=a+b, comparing squares gives ‖m−n‖²=4. The parallelogram identity gives ‖m+n‖²=4−‖m−n‖²=0, so m=−n. Apply this with the two positive radii and their unit contact directions. Then m₂=−m₁ and hence n₂=n₁ or n₂=−n₁. No equality assumption on the center difference is needed for this necessary condition. It applies pointwise even if the pair lies in a correlated subset.

Because the maximum is actually attained, if the nominal directions are not collinear there is no maximizing pair with value U. The universal bound then implies S<U, not merely that every fixed pair has norm less than U with a potentially equal supremum.

#### C.3. Constructive attainment and exact collinear formulas

For the same ray n₂=n₁=n, write A₂−A₁ as the difference of signed radial vectors. If b₁≤b₂, select A₁⁺ and A₂⁻. Then A₂⁻−A₁⁺=−(ρ₁+ρ₂+b₂−b₁)n, whose norm is U. If b₂≤b₁, select A₁⁻ and A₂⁺; their difference is (ρ₁+ρ₂+b₁−b₂)n. The coefficient is nonnegative in both cases. This proves attainment of ρ₁+ρ₂+|b₁−b₂|. In case b₁=b₂ either mixed choice attains it.

For opposite rays n₂=−n₁, use both inward contacts. Then A₂⁻−A₁⁻=(ρ₁+ρ₂+b₁+b₂)n₁. The norm equals U and both actual positions lie in the product. These constructions need only μ≥0 and nonnegative uncertainty radii, so collinear attainment also covers the singleton cases. With positive parameters, combining necessity, attainment, compactness and the upper bound yields the exact iff in the selected Theorem 3. The scalar identities for U in collinear cases are separately formalized.

For zero μ, S=U=0 for all directions. If one uncertainty radius is zero and the other is positive, its associated radius and shift vanish and its error vector is identically zero; S=ρ+b for the remaining body by B, and U has exactly that value irrespective of the angle. If both radii are zero, S=U=0. These are direct consequences of the proved pointwise bounds and radial identities, not an extension of the separately selected positive-parameter iff. No separate degenerate maximum-classification wrapper is claimed.

#### C.4. Comparison with the individual triangle estimate

From B, Mᵢ=ρᵢ+bᵢ. The elementary triangle bound for independent or correlated admissible pairs is T=M₁+M₂. The geometry-dependent U is no larger:

    T−U = b₁+b₂−‖b₁n₁−b₂n₂‖ ≥ 0.

For both shifts positive, equality of T and U requires opposite nominal directions by the same scaled radial distance lemma as C.2, and the opposite-ray construction attains both. Hence T is strictly above U in all other directions. In the aligned case the improvement is 2 min(b₁,b₂), and U=S. For noncollinear directions S<U; even U need not be exact. These are elementary consequences of the formal results, not a newly selected theorem or comparative orbital-performance claim. They concern the same independent positional domain, not the common-shift domain of the previous main results.

### D. The four-contact certificate and its half-chord precision

Retain μ>0 and both 0<εᵢ<rᵢ. Take the four explicit differences between A₂⁻, A₂⁺ and A₁⁻, A₁⁺. Their norms can be evaluated by scalar multiplications of n₁,n₂, vector sums and Euclidean norms. Explicitly, in terms of ρᵢ,bᵢ, the four norms are

    ‖(ρ₁+b₁)n₁−(ρ₂+b₂)n₂‖,
    ‖(ρ₁+b₁)n₁+(ρ₂−b₂)n₂‖,
    ‖(ρ₁−b₁)n₁+(ρ₂+b₂)n₂‖,
    ‖(ρ₂−b₂)n₂−(ρ₁−b₁)n₁‖.

The function radialContactLower takes arbitrary coefficients and directions and returns their largest norm; newtonianDifferentialErrorLower substitutes the physical radii and shifts. The signs in the list follow by subtracting the individual contact errors, using ‖−v‖=‖v‖ where needed. Each pair is attainable on the full product. Any universal bound on the error norm, in particular the attained S, must bound all four values. Therefore L≤S≤U. If only a subset of K₁×K₂ is admitted, the proof of L≤S does not apply unless the chosen contact pair attaining L is still admitted.

#### D.1. Lower bound from the larger mixed-contact pair

Define the positive quantity Q=ρ₁+ρ₂+|b₁−b₂| and half-chords c=‖n₁+n₂‖/2, t=‖n₁−n₂‖/2. The weighted norm identity, for real a,b and unit n,m, is

    ‖an+bm‖² = (a+b)² c²+(a−b)² t²,

where here c=‖n+m‖/2 and t=‖n−m‖/2. The two half-chords satisfy c²+t²=1 by the parallelogram identity. Equivalently,

    4‖an+bm‖²−(a+b)²‖n+m‖²=(a−b)²‖n−m‖²≥0.

For a,b≥0, the quantities compared after taking square roots are nonnegative, giving ‖an+bm‖≥(a+b)c. In our mixed radial pairs, the coefficients are (ρ₁+b₁,ρ₂−b₂) or (ρ₁−b₁,ρ₂+b₂). Their nonnegativity follows from B. The larger coefficient sum is exactly Q, so L≥Qc, independently of which of the four norms is actually largest. The proof does not assume the maximum occurs at one of the mixed pairs.

#### D.2. Upper bound from the center difference

With d=min(b₁,b₂)‖n₁−n₂‖=2 min(b₁,b₂)t≥0, if b₁≥b₂ decompose

    b₁n₁−b₂n₂=(b₁−b₂)n₁+b₂(n₁−n₂).

Thus ‖b₁n₁−b₂n₂‖≤b₁−b₂+b₂‖n₁−n₂‖. When b₂≥b₁, use b₁(n₁−n₂)−(b₂−b₁)n₂ and get the same expression with |b₁−b₂| and the smaller shift. Substituting into U gives U≤Q+d. The exact order is now Qc≤L≤S≤U≤Q+d. This upper estimate depends on direction even though no angular function is used in Lean.

#### D.3. Relative-width calculation and limits

For n₁+n₂≠0, c>0, and positive Q implies L≥Qc>0. Since U≤Q+d and Q+d≥0, division by the positive L and comparison with Qc gives

    (U−L)/L = U/L−1
      ≤ (Q+d)/(Qc)−1 = (1+d/Q)/c−1.

The formal proof isolates the scalar division inequality for arbitrary real L,U,Q,c,d under Q>0, c>0, d≥0, Qc≤L and U≤Q+d. The four-contact theorem combines it with the physical bounds and applies to any maximizing pair, whose existence is supplied by the preceding maximum theorem. No exact maximizer algorithm is implied.

If one expresses the angle between the unit vectors as θ∈[0,π], elementary Euclidean geometry gives c=cos(θ/2) and t=sin(θ/2). Thus, for θ<π, the right side can also be written

    [1+2 min(b₁,b₂) sin(θ/2)/Q]/cos(θ/2)−1.

This is the mathematical interpretation of the verified chord form; an explicit Lean theorem for the trigonometric conversion is not yet included. The proof itself needs neither angular functions nor any particular orbital plane. For fixed positive radii and shifts, as n₂ approaches n₁, c→1 and d→0, so the relative ceiling tends to zero. At exact alignment L=S=U. At exact opposition the relative ceiling with c in the denominator is not stated, but L=S=U directly from the both-inward contact construction. The width formula does not assert monotonicity for intermediate angles. For the positive-parameter full product, L is nonzero even at opposition by that explicit construction. Degenerate cases can be read separately as in C.3.

The exact ratio b/ρ=η(3−η²)/2, η=ε/r, shows why small relative positional uncertainty suppresses the shift term compared with the radius term. At fixed radial parameters the directional half-chords quantify approach to exactness, while varying ε/r affects d/Q. This is an interpretation of the exact identities; no general asymptotic error constant or new uniform bound beyond the verified inequality is claimed.

### E. Reproducible illustrative comparison

Use μ=1 in scaled units, r₁=r₂=3, ε₁=1 and ε₂=0.65. The numerical illustration fixes n₁=(1,0,0) and n₂=(cos θ,sin θ,0), only to display a particular family of nominal directions. The original uncertainty balls remain three-dimensional. The exact formulas for ρ and b are evaluated for each body, then the four radial differences give L, the center-difference norm gives U, and the chord quantities give the analytic ceiling. The individual sum bound is T≈0.2088552 in these scaled acceleration units and is constant with angle.

| Angle | L | U | Relative enclosure width | Analytic ceiling |
| ---: | ---: | ---: | ---: | ---: |
| 0° | 0.1749390 | 0.1749390 | 0.0000% | 0.0000% |
| 5° | 0.1748301 | 0.1750422 | 0.1213% | 0.9417% |
| 20° | 0.1732043 | 0.1765321 | 1.9213% | 4.9612% |
| 40° | 0.1681096 | 0.1807042 | 7.4919% | 13.4742% |
| 90° | 0.1555166 | 0.1949775 | 25.3741% | 60.8088% |
| 180° | 0.2088552 | 0.2088552 | 0.0000% | not stated |

At θ=40° the computed enclosure width is approximately 0.0125946; using the same L with the individual triangle bound gives approximately 0.0407456. The enclosure improvement in this example is quantitative and not a comparison of runtime. At θ=0° and 180° exactness follows from the proven collinear endpoint choices, not from rounded numerical equality. At other angles the values in the table are evaluations of the enclosure endpoints, not of S itself. Floating-point digits are rounded, not certified intervals; therefore the table cannot serve as a numerical exclusion certificate. For rigorous use one must enclose all input quantities and evaluate lower endpoints downward and upper endpoints upward using validated arithmetic. A tolerance can then be checked against positive lower endpoints with the proven relative-width inequality.

![Relative-width comparison](figures/m007/theorem4-relative-width.svg)

The [figure companion](m007-explanatory-figures.md) provides the six other drawings and their explanatory captions, with actual meridional sections rather than assumed spherical acceleration images.

### F. Physical limitations and remaining mathematics

The results address exact instantaneous Newtonian acceleration due to one point source. They do not determine actual positional uncertainties, a time-dependent source ephemeris, a gravitational many-body solution, observational coverage, perturbation propagation or an encounter window. With multiple sources, any sum bound needs separately justified source-relative enclosures; their true errors may be correlated. The independent product may be a conservative relaxation of a correlated joint set, in which case U still bounds every admissible pair but S and L for the full product need not describe the smaller domain. In a common displacement, pair separation is unchanged and the earlier common-mode theorems preserve cancellation not captured by treating the individual balls independently. For a noncollinear pair the exact maximum of the true product is not evaluated here; the four-contact enclosure is a certificate rather than a solution to the general optimization problem. Planar support reduction, algebraic support optimization, certified interval evaluation, comparison to validated linearization, and extension to correlated or anisotropic uncertainties remain open research objectives. Geometric novelty, scientific priority and practical performance require external specialist assessment.

### G. Complete declaration-by-declaration scientific index

All statements below refer to the exact source [NewtonianEnclosingBall.lean](../AsteroidPairs/NewtonianEnclosingBall.lean). The identifiers are the permanent entries in [Chapter 1.2](main-result-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors); they are not extra results. Four statements (contact characterization, maximum classification, four-contact enclosure and sharp single-body wrapper) were selected together. The other supporting declarations have recorded Lean compilation. The seven noncomputable definitions in this module (center, radius, shift, differential error, upper expression, radial-contact maximum and physical lower expression), together with the pre-existing Newtonian field, are mathematical definitions, not independently selected theorem IDs.

**R138 — Scalar polynomial certificate including strictness.** For r > ε ≥ 0, r−ε ≤ R ≤ r+ε and 2t ≥ R²+r²−ε², the scalar expression rk²+rR⁴−2(r²+ε²)Rt is nonpositive; it is strictly negative when both radial inequalities are strict. Here k=r²−ε².

Formal reference: `AsteroidPairs.newtonianAccelerationBall_polynomial_bounds`.

**R139 — Non-strict polynomial certificate.** The same scalar inequality without the strictness conclusion.

Formal reference: `AsteroidPairs.newtonianAccelerationBall_polynomial_le`.

**R140 — Whole-image enclosure and interior strictness.** For μ ≥ 0, 0 ≤ ε < ‖x‖ and ‖y−x‖ ≤ ε, ‖g(y)−C‖ ≤ ρ; for μ > 0 and r−ε < ‖y‖ < r+ε the inequality is strict.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_bounds`.

**R141 — Whole-image enclosure.** The non-strict acceleration ball inequality, including μ=0 and ε=0.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_enclosingBall_le`.

**R142 — Radial direction at extremal radius.** If unit n,m and positive r,R satisfy ‖Rm−rn‖ ≤ ε, r > ε ≥ 0, and R=r−ε or R=r+ε, then m=n.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_radial_of_endpoint`.

**R143 — Exact antipodal radial accelerations.** For r > ε ≥ 0 and unit n, the two positions (r±ε)n have positional distance ε and map to C±ρn with matching signs (inward gives C−ρn). The vector identities permit any real μ.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_radial_contacts`.

**R144 — Nonnegative enclosing radius.** ρ ≥ 0 for μ, ε ≥ 0; this sign statement does not require the clearance hypothesis.

Formal reference: `AsteroidPairs.newtonianAccelerationBallRadius_nonneg`.

**R145 — Exact characterization of contacts.** For μ>0, r>ε≥0, unit n and admissible y, ‖g(y)−C‖=ρ exactly when y is one of the two radial endpoints.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff` · selected in the four-statement Comparator package.

**R146 — Antipodal center penalty.** For any C,Z, unit n, ρ≥0, and bounds ‖C±ρn−Z‖≤s at both signs, ρ²+‖C−Z‖²≤s².

Formal reference: `AsteroidPairs.physicalAntipodalBall_center_penalty`.

**R147 — Minimal radius and unique center.** For μ≥0, r>ε≥0, unit n and any enclosing ball with center Z and radius s, the center penalty holds, ρ≤s and s=ρ implies Z=C.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_minimal`.

**R148 — Attained image diameter.** Under μ≥0, r>ε≥0 and unit n, every admissible pair has acceleration distance at most 2ρ, and a pair attains it.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_diameter`.

**R149 — Sign of the inward shift.** For μ≥0 and r>ε≥0, b≥0; if μ>0 and ε>0 then b>0.

Formal reference: `AsteroidPairs.newtonianAccelerationErrorBallShift_sign`.

**R150 — Explicit translated center.** For r>ε≥0 and unit n, C−g(rn)=−bn, as an algebraic identity for any real μ.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_errorCenter`.

**R151 — Individual error enclosure.** For μ≥0 and an admissible positional ball, A=g(y)−g(x) satisfies ‖A+bn‖≤ρ.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_errorBall_le`.

**R152 — Attainable radial error vectors.** Under r>ε≥0 and unit n, both radial positions have distance ε from x and the errors are −(ρ+b)n and (ρ−b)n; the identities permit any real μ.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_errorBall_radial_contacts`.

**R153 — Pointwise differential upper bound.** For μ≥0, rᵢ>εᵢ≥0 and unit nᵢ, any admissible actual positions satisfy ‖A₂−A₁‖≤U. No independence hypothesis is needed for this inequality.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_le`.

**R154 — Positive enclosing radius.** If μ>0, 0<ε<‖x‖, then ρ>0.

Formal reference: `AsteroidPairs.newtonianAccelerationBallRadius_pos`.

**R155 — Centered contact directions.** If μ>0, r>ε≥0 and an admissible error has ‖A+bn‖=ρ, then A+bn=ρm with m=n or m=−n.

Formal reference: `AsteroidPairs.physicalNewtonianAcceleration_errorBall_contact_direction`.

**R156 — Equality in a positive scaled radial distance.** For a,b>0 and unit n,m, ‖an−bm‖=a+b implies n=−m.

Formal reference: `AsteroidPairs.physicalPositiveRadial_sub_norm_eq_imp_neg`.

**R157 — Necessity of collinearity for equality.** Under positive μ and both positive uncertainties, if any admissible pair attains U then n₂=n₁ or n₂=−n₁.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_eq_imp_collinear`.

**R158 — Constructive collinear attainment.** For μ≥0, rᵢ>εᵢ≥0 and unit collinear nᵢ, there exist admissible positions attaining U.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_collinear_attains`.

**R159 — Exclusion of the source.** If ε<‖x‖ and ‖y−x‖≤ε then y≠0.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_ne_zero`.

**R160 — Compact Euclidean closed ball.** Every physical Euclidean closed ball is compact (including the empty negative-radius case).

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_isCompact`.

**R161 — Continuity away from the source.** For ε<‖x‖, g is continuous on the positional closed ball, for any real μ.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_continuousOn`.

**R162 — Abstract continuity of differential residual norm.** For a field from a topological space to a normed additive commutative group, continuous on each of two sets, the norm of the difference of the two field values translated by fixed target vectors is continuous on the product.

Formal reference: `AsteroidPairs.continuousOn_differentialResidual_norm`.

**R163 — Abstract compact-product maximum.** For two nonempty compact sets and a field continuous on each, the translated differential residual norm attains its maximum at a pair in their product.

Formal reference: `AsteroidPairs.compact_differentialResidual_norm_exists_max`.

**R164 — Metric ball membership equivalence.** Membership in Metric.closedBall x ε is exactly ‖y−x‖≤ε in the physical Euclidean norm.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_mem_iff`.

**R165 — Existence of the physical maximum.** For 0≤εᵢ<‖xᵢ‖ (any real μ), there exists an admissible pair attaining the maximum of the physical differential error norm.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_exists_max`.

**R166 — Attained maximum and exact collinear classification.** For μ>0, rᵢ>εᵢ>0 and unit nᵢ, an admissible maximizing pair exists, S≤U, equality holds iff the directions are collinear, and S<U otherwise.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification` · selected in the four-statement Comparator package.

**R167 — Closed collinear upper expressions.** For μ≥0, rᵢ>εᵢ≥0 and unit n₁, n₂=n₁ implies U=ρ₁+ρ₂+|b₁−b₂|, and n₂=−n₁ implies U=ρ₁+ρ₂+b₁+b₂.

Formal reference: `AsteroidPairs.newtonianDifferentialErrorUpper_collinear_forms`.

**R168 — Exact shift-to-radius ratio.** For μ>0, r>ε>0 and unit n, b/ρ=ε(3r²−ε²)/(2r³).

Formal reference: `AsteroidPairs.newtonianAccelerationErrorBallShift_div_radius`.

**R169 — Shift strictly smaller than radius.** For the same positive parameters, b<ρ.

Formal reference: `AsteroidPairs.newtonianAccelerationErrorBallShift_lt_radius`.

**R170 — Weighted sum lower bound.** For a,b≥0 and unit n,m, (a+b)‖n+m‖/2≤‖an+bm‖.

Formal reference: `AsteroidPairs.physicalWeightedRadial_sum_lower`.

**R171 — Difference of two radial shifts.** For nonnegative b₁,b₂ and unit n₁,n₂, ‖b₁n₁−b₂n₂‖≤|b₁−b₂|+min(b₁,b₂)‖n₁−n₂‖.

Formal reference: `AsteroidPairs.physicalRadialShift_sub_norm_le`.

**R172 — Four-contact lower chord bound.** For bᵢ≥0, bᵢ≤ρᵢ and unit nᵢ, the largest of the four radial error differences is at least (ρ₁+ρ₂+|b₁−b₂|)‖n₁+n₂‖/2.

Formal reference: `AsteroidPairs.radialContactLower_ge_aligned_mul_halfChord`.

**R173 — Four-contact values below a universal bound.** For rᵢ>εᵢ≥0 and unit nᵢ, if a real number S bounds the differential residual norm on all admissible pairs, then L≤S. The endpoint identities require no sign hypothesis on μ.

Formal reference: `AsteroidPairs.newtonianDifferentialErrorLower_le_of_forall`.

**R174 — Abstract relative-width algebra.** For real L,U,Q,c,d with Q>0, c>0, d≥0, Qc≤L and U≤Q+d, then L>0 and (U−L)/L≤(1+d/Q)/c−1.

Formal reference: `AsteroidPairs.differentialEnclosure_relative_width_le`.

**R175 — Four-contact enclosure and relative precision.** For μ>0, rᵢ>εᵢ>0 and unit nᵢ and any admissible maximizing pair of value S, L≤S≤U, Q>0, Qc≤L, U≤Q+d. If n₁+n₂≠0, L>0 and the stated relative-width bound holds.

Formal reference: `AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure` · selected in the four-statement Comparator package.

**R176 — Unified sharp single-image theorem.** For μ≥0, r>ε≥0 and unit n, the selected statement combines whole-image inclusion, the necessary center penalty for any enclosing ball, minimum radius, uniqueness at that radius, and universal and attained diameter 2ρ.

Formal reference: `AsteroidPairs.physicalNewtonianAccelerationBall_sharp` · selected in the four-statement Comparator package.

[Back to Chapter 1.2](main-result-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) · [Verification record](building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima) · [Back to table of contents](../README.md#table-of-contents)
