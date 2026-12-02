[↑ Back to table of contents](../README.md#table-of-contents)

## 3. Scientific audience and possible relevance

### Who may find this useful, and why?

| Audience / community | Potential interest |
| --- | --- |
| **Celestial mechanics, minor-planet and asteroid-pair researchers** | Rigorous limits on candidate separation epochs, with transparent physical assumptions and explicit mass/NG uncertainty. |
| **Validated numerics and dynamical-systems researchers** | Proof certificates that exclude entire ranges of possible histories rather than sampling finite ensembles. |
| **Lean, Mathlib, and formal-methods communities** | An applied testbed for formal verification of differential dynamics, uncertainty bounds, and independently checked scientific certificates. |
| **AI-for-science and research-methodology community** | A documented experiment in which an LLM proposes and formalizes mathematics within a research program directed by a human investigator. |

**Novelty and relevance are explicitly open questions.** Neither the human author nor GPT-6 claims mathematical priority, a new astronomical discovery, or publication-level significance. Automatic novelty/relevance assessments may inform the investigation, but **the scientific community, through critical expert assessment and peer review, will determine any actual novelty and relevance**. Lean checks logical validity relative to formal assumptions; it does not establish originality or whether a physical model faithfully represents nature.

**Provenance for Palomar:** `formalization.yaml` focuses exclusively on selected **R059** (substantive Lean proof in Action #328, independent Comparator passed in Action #339). The earlier R058 proof remains historically independently checked in Actions #293/#299 and merged via PR #44, **not** selected now. Other Lean results and their historical verification remain documented in Appendix A and `research-ledger.json`, not in the registry abstract. The published UM26/RN221 study supplies observational background; Mathlib is a software dependency, and `spectral_geometry` was used only as a workflow reference.

