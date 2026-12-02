[↑ Back to table of contents](../README.md#table-of-contents)

## 6. Research methodology and maintenance rules

The README is a short scientific entry point; this chapter is the operational record for deciding the next research step. It distinguishes what the Lean kernel has accepted from what remains open, so later work can proceed without confusing objectives with achievements.

GPT-6 may propose changing the roadmap, ordering, or method **in agreement with Alessandro Odasso**, based on failed approaches, new theorems, better validation methods, or scientific feedback. The human project lead directs decisions; no plan is immutable.

**Merge protocol:** when adding mathematical results, append to [Appendix A](results-catalogue.md) **without deleting or renumbering earlier results**, update the Roadmap when milestones change, and synchronize exact theorem/source references and verification categories with `research-ledger.json`. Maintain `formalization.yaml` as standards-compliant Palomar metadata and `PALOMAR.md` as a short orientation, updating their scientific scope when needed. Never label a theorem Lean-compiled or Comparator-verified until the corresponding CI run succeeds; do not merge a failed mathematical result.

**Mandatory documentation freshness review:** for every result-changing PR, and again before merging, reread the **entire** README and [Appendix A](results-catalogue.md), the [roadmap](research-roadmap.md) and relevant Lean source comments, and audit `research-ledger.json` and any materially affected scientific scope in `formalization.yaml` and `PALOMAR.md`. Correct *all* statements made obsolete by new results: executive summaries, “still open” assertions, current status, totals, recent-run wording, roadmap priorities and cross-references—not just the newly appended result entry. Preserve every earlier mathematical result, retain links to successful verification runs, and label older count snapshots as historical. Report current unverified or pending work accurately; unsuccessful CI attempts are visible in GitHub Actions and do not need a chronology in the README. Static checks protect the cumulative internal ledger but do not replace semantic editorial review or scientific assessment.

The build-and-Comparator workflow design was adapted, in read-only reference, from [`alexodas/spectral_geometry`](https://github.com/alexodas/spectral_geometry); that repository is independent and has not been modified for this project.

### 6.1. Palomar Registry compatibility

**Palomar Registry compatibility.** [`formalization.yaml`](../formalization.yaml) and [`PALOMAR.md`](../PALOMAR.md) must follow the official [Palomar Registry submission instructions](https://palomar-registry.org/how-to-submit) and the [formalization.yaml standard (v0.4)](https://github.com/mathlib-initiative/formalization.yaml). Do not invent metadata sections or duplicate commit/build history, which belongs to GitHub. Include only standard metadata fields, with optional fields only when useful for accurate provenance, authorship, automation, sources, fidelity, scope or scientific review. A Lean build is not a peer-reviewed astronomical result.

`PALOMAR.md` must remain a short submission-oriented introduction, **pointing to this README rather than copying the cumulative results or roadmap**. The registry-facing `formalization.yaml` describes **only R059**, independently Comparator-verified in Action #339; cumulative R001–R059 and M001–M006 history belongs in the separate internal [`research-ledger.json`](../research-ledger.json), used by CI but **not** part of the Palomar metadata schema. Preserve every proof's identity and the distinction between compilation, individual independent Comparator checks, conditional physical assumptions and validated astronomical applications.

### 6.2. Navigation and historical preservation

Keep the README short, featuring only the author-selected important theorem(s), with a figure per main result. Preserve all prior Rxxx and Mxxx entries, exact Lean theorem names, original proof sources, successful CI evidence and recorded limitations in [Appendix A](results-catalogue.md), the [research roadmap](research-roadmap.md) and [research-ledger.json](../research-ledger.json). Update [the canonical module catalogue](building-and-verification.md#41-canonical-lean-module-catalogue) if the set of Lean modules changes. Do not silently promote a compiled-only result to independent Comparator-verified; update the ledger only after the actual run succeeds.
