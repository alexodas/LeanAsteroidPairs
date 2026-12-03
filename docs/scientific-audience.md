[↑ Back to table of contents](../README.md#table-of-contents)

## 3. Scientific audience and possible relevance

### Who may find this useful, and why?

| Audience / community | Potential interest |
| --- | --- |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous limits on candidate separation epochs, with transparent physical assumptions and explicit mass/NG uncertainty. |
| **Validated numerics and dynamical-systems researchers** | Proof certificates that exclude entire ranges of possible histories rather than sampling finite ensembles. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

**Novelty and relevance are explicitly open questions.** Neither the research director nor the AI-generated formalization claims mathematical priority, a new astronomical discovery, or publication-level significance. Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature.

**Provenance for Palomar:** [`formalization.yaml`](../palomar/r059-newtonian-exclusion-description-v2/formalization.yaml) presents the currently selected main theorem using the scientific description in its corresponding §1.1 subsection of the README, without internal result numbering or CI history. The technical [verification chapter](building-and-verification.md#43-palomar-and-independent-statement-verification) records Lean/Comparator evidence; the other established mathematical results are integrated into the [scientific detail chapter](main-result-details.md#12-scientific-details-and-supporting-lemmas), with historical verification recorded in [Chapter 4](building-and-verification.md#432-historical-verification-record). The published UM26/RN221 study supplies observational background; Mathlib is a software dependency, and `spectral_geometry` informed the documentation methodology.

