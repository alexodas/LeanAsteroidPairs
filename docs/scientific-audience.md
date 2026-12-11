[↑ Back to table of contents](../README.md#table-of-contents)

## 3. Scientific audience and possible relevance

### Who may find this useful, and why?

The programme combines mathematical analysis of Newtonian fields, celestial mechanics and rigorous computational certification. The audiences below include potential readers of the [established results](../README.md#1-research-overview-and-main-results) and of the [acquired spatial results](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration). A prospective use is not evidence that the corresponding theorem or application has already been established.

| Audience / community | Potential interest |
| --- | --- |
| **Mathematical analysts and researchers in sharp inequalities** | Exact operator norms, optimal universal constants and global Lipschitz estimates on nonconvex exterior domains. The acquired spatial estimates may be of independent mathematical interest. |
| **Potential theory and gravitational-gradient researchers** | Quantitative stability of the Newtonian tidal tensor and exact finite differences of gravitational acceleration. Possible relevance to gravity-gradient modelling, subject to the point-source and clearance assumptions. |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous bounds on differential gravitational perturbations and, in later work, candidate separation epochs and encounter windows, with transparent physical assumptions and explicit mass and NG uncertainty. |
| **Validated numerics, dynamical-systems and uncertainty-propagation researchers** | Bounds preserving cancellation of common errors, useful ingredients for rigorous trajectory enclosures and shared-reference certificates over correlated scenario families. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, sharp constants and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

### Why the acquired spatial results may merit independent attention

The [second principal result](../README.md#112-sharp-common-displacement-stability-of-newtonian-differential-acceleration) bounds the change in differential Newtonian acceleration under common displacement. Its supporting mathematics establishes the exact local second-derivative norm and the globally optimal tidal-tensor coefficient with endpoint clearance alone. The common-displacement bound needs clearance on the two pair segments only; the coefficient 6 is proved universally optimal. These are Lean-compiled mathematical results, not observational certificates or evidence of novelty.

### Quantitative motivation: preserving common-error cancellation

The gain in the common-displacement bound can be expressed without assuming a specific orbit. Let G be the gravitational constant, M the source mass, d > 0 a certified minimum source clearance, Q ≥ 0 an upper bound on the pair separation, and ε ≥ 0 an upper bound on a common displacement relative to the source. All three geometric quantities are lengths. Use physical Euclidean norms throughout.

If the individual displacement segments maintain clearance d, the classical Euclidean derivative bound 2GM/d³ for each acceleration field evaluation gives the independent-error budget

    E_ind = 4GMε/d³.

The proved differential estimate instead gives the certified mathematical upper bound

    E_diff = 6GMQε/d⁴,

under the pair-segment clearance assumptions in the principal result §1.1.2. Both budgets have units of acceleration. Where both sets of assumptions hold and GMε > 0, their ratio is

    E_diff / E_ind = 3Q/(2d).

For example, at the illustrative dimensionless scale Q/d = 10⁻⁴, the differential budget would be 0.00015 times the independent budget, or approximately 6,667 times smaller. This is a comparison of upper bounds, conditional on satisfying the relevant geometric assumptions. It is not a measured ephemeris error, an estimate of the actual acceleration error, a certified orbital-error reduction or a demonstrated computational speedup. It illustrates why keeping the pair-separation factor can matter when a common external source is far from both bodies.

The intended astronomical benchmarks are the extremely young pair **(458271) 2010 UM26 and 2010 RN221** ([observational study](https://doi.org/10.1051/0004-6361/202244589)) and the complementary asteroid–planet case **(99942) Apophis and Earth**. The same spatial mathematics should apply to both cases, with different physical scales and clearance conditions. Establishing rigorous orbital consequences still requires whole-interval existence, validated input and source enclosures, nonlinear dynamical response bounds, and a checked exclusion certificate. These remain separate objectives in the [research roadmap](research-roadmap.md#5-research-roadmap-and-open-questions).

### Scientific assessment and possible registry relevance

**Novelty and relevance are explicitly open questions.** Neither the research director nor the AI-generated formalization claims mathematical priority, a new astronomical discovery, or publication-level significance. Gravitational gradient tensors, derivatives of the Newtonian potential and general Lipschitz estimates are classical. For specialist background, see [Casotto and Fantino (2009)](https://doi.org/10.1007/s00190-008-0276-z) and [Novák et al. (2019)](https://doi.org/10.1016/j.earscirev.2019.102937). These sources concern gravitational potential derivatives and do not establish priority for the selected sharp common-displacement statement. A proof of A alone may be an exercise in known mathematics; even B and C may have known equivalents or follow relatively directly from established results. The intended contribution must be assessed against specialist literature, not inferred from the absence of an identical formulation in a preliminary search.

The acquired A–B–C development, including universal optimality of C, the genuinely global estimate and the conditional comparison of common-displacement error budgets, could plausibly provide the substance of a short research note for mathematical analysis or mathematical celestial mechanics. This is a reason to investigate possible relevance to the [Palomar Registry](https://palomar-registry.org/how-to-submit), not a claim that the theorem meets its criteria or will be accepted. Any registry-facing assessment should consider the exact proved statements, their relationship to prior work, and the scientific significance of the quantitative consequences. Formalization is valuable evidence of mathematical correctness, but does not by itself establish the interest of the result.

Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature. The acquired bounds and universal optimality of C have compiled in Lean. Selection for independent comparison or external submission is a separate decision under the [research methodology](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness).

### Exact extremal geometry for finite positional uncertainty

The [fourth principal result](../README.md#114-sharp-minimum-enclosing-balls-for-newtonian-acceleration-images-and-exact-collinear-differential-error-maxima) may interest researchers in geometric inequalities, radial nonlinear maps, celestial mechanics and validated uncertainty propagation. It gives the explicit minimum enclosing ball of the image of a full three-dimensional positional ball under one Newtonian point-source field, with unique center and exactly attained diameter. It determines the only sphere contacts, uses them to classify precisely the equality cases of an attained differential-error upper bound, and gives a four-contact enclosure with an explicit relative-width certificate. For independent position uncertainty the two radii may differ and the displacements need not be parallel or coplanar with orbital trajectories. The pointwise upper bound is valid for correlated subsets, but the full-product lower bound and sharpness cannot simply be transferred to them.

The possible value is a cheap exact local geometric predicate, complementary to support optimization or rigorous interval computation. It may be useful near aligned nominal source directions, without assuming that real asteroid pairs necessarily have such justified uncertainty balls. The [scientific details](newtonian-enclosing-balls-scientific-details.md#1211-exact-newtonian-acceleration-image-geometry-and-independent-differential-errors) and [figure companion](m007-explanatory-figures.md) distinguish numerical illustrations from formal results. A real exclusion certificate still needs validated inputs, dynamics, correlated uncertainty where appropriate, and a comparison with existing validated methods. The general noncollinear maximum, scientific novelty and practical performance remain open.

### Provenance and verification

**Provenance for Palomar:** the active [four-statement `formalization.yaml`](../palomar/newtonian-enclosing-balls-and-differential-maxima-v3/formalization.yaml) presents the current joint scientific description in its corresponding §1.1.4 subsection of the README, without internal result numbering or CI history. The preceding multiscale candidate remains preserved. The technical [verification chapter](building-and-verification.md#43-palomar-and-independent-statement-verification) records Lean/Comparator evidence; the other established mathematical results are integrated into the [scientific detail chapter](main-result-details.md#12-scientific-details-and-supporting-lemmas), with historical verification recorded in [Chapter 4](building-and-verification.md#432-historical-verification-record). The published UM26/RN221 study supplies observational background; Mathlib is a software dependency, and `spectral_geometry` informed the documentation methodology.

The preceding registered common-displacement theorem includes the upper bound and its universal optimality and has passed independent comparison. Its supporting results A and B have compiled in Lean, but were not individually selected for Comparator. The revised editorial candidate has also passed the full build and independent comparison (see [§4.3.3](building-and-verification.md#433-sharp-common-displacement-stability-of-newtonian-differential-acceleration)). That historical selection is registered as [PALOMAR-2026-12-05-000030 (version 1)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000030&version=1); registration does not establish mathematical priority or scientific relevance. The separate [registered sharp Cartesian acceleration-field coefficient](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1) provides methodological context, not evidence that the Euclidean second-derivative and differential-stability results are new.

The [third principal result](../README.md#113-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors) provides a two-sided certified estimate of the worst-case spatial differential-acceleration error for a convex admitted displacement region and supplied self-similar triangular covers. The interval width has an explicit contraction law, enabling arbitrary absolute accuracy under those hypotheses. It is complementary to the earlier universal stability estimate, not a claim of superiority over other numerical methods. It does not supply an orbit-family exclusion certificate or observationally validated uncertainty region. The exact selected statement and the editorial v3 candidate passed Lean and independent comparison; no registration of this third theorem is claimed. See [§4.3.4](building-and-verification.md#434-certified-multiscale-enclosure-of-newtonian-differential-acceleration-errors).

The fourth principal result's four exact statements have passed independent NanoDa and con-ron comparison together; see [§4.3.5](building-and-verification.md#435-sharp-enclosing-balls-and-exact-collinear-differential-error-maxima). The other supporting declarations have recorded Lean compilation. The editorial v3 package preserves the verified mathematical inputs; no external submission is claimed.
