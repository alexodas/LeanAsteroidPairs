[↑ Back to table of contents](../README.md#table-of-contents)

## 3. Scientific audience and possible relevance

### Who may find this useful, and why?

The programme combines mathematical analysis of Newtonian fields, celestial mechanics and rigorous computational certification. The audiences below include potential readers of the [established results](../README.md#1-research-overview-and-main-results) and of the [designated research target](work-in-progress.md#21-current-research-target). A prospective use is not evidence that the corresponding theorem or application has already been established.

| Audience / community | Potential interest |
| --- | --- |
| **Mathematical analysts and researchers in sharp inequalities** | Exact operator norms, optimal universal constants and global Lipschitz estimates on nonconvex exterior domains. The designated spatial theorem may be of independent mathematical interest. |
| **Potential theory and gravitational-gradient researchers** | Quantitative stability of the Newtonian tidal tensor and exact finite differences of gravitational acceleration. Possible relevance to gravity-gradient modelling, subject to the point-source and clearance assumptions. |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous bounds on differential gravitational perturbations and, in later work, candidate separation epochs and encounter windows, with transparent physical assumptions and explicit mass and NG uncertainty. |
| **Validated numerics, dynamical-systems and uncertainty-propagation researchers** | Bounds preserving cancellation of common errors, useful ingredients for rigorous trajectory enclosures and shared-reference certificates over correlated scenario families. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, sharp constants and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

### Why the designated spatial theorem may merit independent attention

The current target, **Sharp differential stability bounds for Newtonian gravitational fields**, is described precisely in [§2.1](work-in-progress.md#21-current-research-target). Its three proposed components have different roles:

- **A — Exact local second-derivative norm:** determine the induced Euclidean bilinear operator norm of the second derivative of the point-source acceleration and establish its exact value. This supplies the local analytic foundation; differentiation of the Newtonian potential itself is classical.
- **B — Sharp global tidal-tensor stability:** establish the least universal coefficient for the variation of the tidal tensor when only the two evaluation points have certified source clearance. The exterior of the excluded sphere is nonconvex, so an argument that assumes a safe joining segment would prove a weaker statement.
- **C — Sharp differential stability:** control the change in the exact differential acceleration under a common displacement of both bodies relative to the source, assuming clearance on the two pair segments but not throughout the swept region. Establish optimality of the coefficient, including a limiting configuration witnessing sharpness.

The proposed combination goes beyond a local derivative estimate: it would connect an exact local norm, global geometry and a finite-displacement inequality useful for correlated perturbations. In B and C, proving that no smaller universal coefficient works is an essential part of the target, not an optional refinement. The mathematical statements would be independent of any particular ephemeris, pair masses, numerical integration scheme or observed encounter. Their validity would therefore be relevant to researchers beyond asteroid dynamics, provided the results offer a sufficiently distinctive contribution to the existing literature.

### Quantitative motivation: preserving common-error cancellation

The prospective gain in C can be expressed without assuming a specific orbit. Let G be the gravitational constant, M the source mass, d > 0 a certified minimum source clearance, Q ≥ 0 an upper bound on the pair separation, and ε ≥ 0 an upper bound on a common displacement relative to the source. All three geometric quantities are lengths. Use physical Euclidean norms throughout.

If the individual displacement segments maintain clearance d, the classical Euclidean derivative bound 2GM/d³ for each acceleration field evaluation gives the independent-error budget

    E_ind = 4GMε/d³.

The proposed differential estimate C instead gives the candidate budget

    E_diff = 6GMQε/d⁴,

under the pair-segment clearance assumptions in §2.1. Both budgets have units of acceleration. Where both sets of assumptions hold and GMε > 0, their ratio is

    E_diff / E_ind = 3Q/(2d).

For example, at the illustrative dimensionless scale Q/d = 10⁻⁴, the candidate differential budget would be 0.00015 times the independent budget, or approximately 6,667 times smaller. This is a comparison of upper bounds, conditional on proving C and satisfying the relevant geometric assumptions. It is not a measured ephemeris error, an estimate of the actual acceleration error, a certified orbital-error reduction or a demonstrated computational speedup. It illustrates why keeping the pair-separation factor can matter when a common external source is far from both bodies.

The intended astronomical benchmarks are the extremely young pair **(458271) 2010 UM26 and 2010 RN221** ([observational study](https://doi.org/10.1051/0004-6361/202244589)) and the complementary asteroid–planet case **(99942) Apophis and Earth**. The same spatial mathematics should apply to both cases, with different physical scales and clearance conditions. Establishing rigorous orbital consequences still requires whole-interval existence, validated input and source enclosures, nonlinear dynamical response bounds, and a checked exclusion certificate. These remain separate objectives in the [research roadmap](research-roadmap.md#5-research-roadmap-and-open-questions).

### Scientific assessment and possible registry relevance

**Novelty and relevance are explicitly open questions.** Neither the research director nor the AI-generated formalization claims mathematical priority, a new astronomical discovery, or publication-level significance. Gravitational gradient tensors, derivatives of the Newtonian potential and general Lipschitz estimates are classical. A proof of A alone may be an exercise in known mathematics; even B and C may have known equivalents or follow relatively directly from established results. The intended contribution must be assessed against specialist literature, not inferred from the absence of an identical formulation in a preliminary search.

A successful, self-contained A–B–C result, with sharpness proofs, a genuinely global estimate and a justified comparison of common-displacement error budgets, could plausibly provide the substance of a short research note for mathematical analysis or mathematical celestial mechanics. This is a reason to investigate possible relevance to the [Palomar Registry](https://palomar-registry.org/how-to-submit), not a claim that the theorem meets its criteria or will be accepted. Any registry-facing assessment should consider the exact proved statements, their relationship to prior work, and the scientific significance of the quantitative consequences. Formalization is valuable evidence of mathematical correctness, but does not by itself establish the interest of the result.

Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature. The designated target is not yet a formally verified result. Selection for independent comparison or external submission is a separate decision under the [research methodology](maintenance-rules.md#65-scientific-significance-and-mathematical-distinctiveness).

### Provenance and verification

**Provenance for Palomar:** [`formalization.yaml`](../palomar/r059-newtonian-exclusion-description-v2/formalization.yaml) presents the currently selected main theorem using the scientific description in its corresponding §1.1 subsection of the README, without internal result numbering or CI history. The technical [verification chapter](building-and-verification.md#43-palomar-and-independent-statement-verification) records Lean/Comparator evidence; the other established mathematical results are integrated into the [scientific detail chapter](main-result-details.md#12-scientific-details-and-supporting-lemmas), with historical verification recorded in [Chapter 4](building-and-verification.md#432-historical-verification-record). The published UM26/RN221 study supplies observational background; Mathlib is a software dependency, and `spectral_geometry` informed the documentation methodology.

The existing verification candidate is distinct from the newly designated spatial theorem. This chapter does not change the selected package, its metadata or the scope of any recorded verification. The separate [registered sharp Cartesian acceleration-field coefficient](https://palomar-registry.org/entry?id=PALOMAR-2026-11-19-000007&version=1) provides methodological context, not evidence that the proposed Euclidean second-derivative and differential-stability result is new or will be registered.
