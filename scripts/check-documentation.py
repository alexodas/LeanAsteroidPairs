#!/usr/bin/env python3
"""Check README, active Palomar metadata, and the canonical scientific documentation.

This is a packaging/documentation check, not a substitute for Lean, Comparator,
scientific assessment or peer review.
"""
from pathlib import Path
import json
import re
import subprocess
import sys
from package_history import (
    previous_package_entries, current_package_entries, authorized_draft_retirements, package_name,
    active_package_dir, active_package_path, M007_PACKAGE, M007_SELECTION,
)
from documentation_history import (
    result_rows, mapping_issues, comparator_checked_ids,
    historical_run_links, verification_issues, main_result_rows, main_result_issues,
)

root = Path(__file__).resolve().parent.parent
readme = (root / "README.md").read_text(encoding="utf-8")
results_page = (root / "docs/main-result-details.md").read_text(encoding="utf-8")
roadmap_page = (root / "docs/research-roadmap.md").read_text(encoding="utf-8")
verification_page = (root / "docs/building-and-verification.md").read_text(encoding="utf-8")
wip_page = (root / "docs/work-in-progress.md").read_text(encoding="utf-8")
active = active_package_dir(root, current_package_entries(root))
meta = json.loads((active / "formalization.yaml").read_text(encoding="utf-8"))
comparator = json.loads((active / "comparator.json").read_text(encoding="utf-8"))
issues = []

# The scientific chapter already contains stable IDs, exact Lean names and
# source links. Parse those references directly; do not maintain a second registry.
def milestone_ids(document):
    return re.findall(r"(?m)^<!-- ROADMAP:(M\d{3,}) -->[ \t]*$", document)

results = result_rows(results_page, issues)
roadmap = milestone_ids(roadmap_page)
archive_page = (root / "docs/research-roadmap-history.md").read_text(encoding="utf-8")
archived_roadmap = milestone_ids(archive_page)
if len(roadmap) != len(set(roadmap)):
    issues.append("Active roadmap milestone IDs must be unique")
if roadmap != re.findall(r"(?m)^### (M\d{3,}) — .+$", roadmap_page):
    issues.append("Active roadmap milestone markers and headings differ")


# Registry-facing scientific metadata should use the descriptive theorem
# title, not internal Rxxx milestone identifiers. The scientific chapter and
# sole selected Comparator declaration remain authoritative separately.
metadata_ids = set(re.findall(r"\bR\d{3}\b", json.dumps(meta, ensure_ascii=False)))
if metadata_ids:
    issues.append(f"formalization.yaml must not use internal result IDs: {sorted(metadata_ids)}")
original_proofs = [src for src in meta.get("sources", []) if src.get("type") == "original-proof"]
if len(original_proofs) != 1:
    issues.append("formalization.yaml must cite exactly one selected original Lean proof")
if not meta.get("project", {}).get("name", "").strip():
    issues.append("formalization.yaml needs a descriptive selected theorem title")

# Like the focused Palomar metadata of the reference project, publish only
# the selected theorem in alignment, while preserving all historical results
# in the scientific chapter.
public_alignment = meta.get("alignment", {})
public_rows = public_alignment.get("statements", [])
selected_names = comparator.get("theorem_names", [])
if [row.get("lean") for row in public_rows] != selected_names:
    issues.append("formalization.yaml alignment must contain exactly the selected Comparator theorem")
m007 = active.name == M007_PACKAGE and selected_names == M007_SELECTION
if (not m007 and len(selected_names) != 1) or any(public_alignment.get("namespace") != name.rsplit(".", 1)[0] for name in selected_names):
    issues.append("formalization.yaml alignment namespace must match the selected theorem")
modules = {row.get("lean"): row.get("module") for row in results}
# Explicitly reviewed intermediate selection for comparison before promotion.
# The WIP description is required verbatim; source and package names are fixed.
# Once consolidated, the normal principal-result and module checks apply.
intermediate_descriptions = {}
intermediate_name = "AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction"
intermediate_module = "AsteroidPairs.NewtonianMultiscaleBounds"
if selected_names == [intermediate_name] and intermediate_name not in modules:
    begin = "<!-- INTERMEDIATE_CANDIDATE_DESCRIPTION_BEGIN:" + intermediate_name + " -->"
    end = "<!-- INTERMEDIATE_CANDIDATE_DESCRIPTION_END:" + intermediate_name + " -->"
    source_path = root / "AsteroidPairs/NewtonianMultiscaleBounds.lean"
    if (active.name not in {"multiscale-differential-acceleration-enclosure",
                                "multiscale-differential-acceleration-enclosure-v2"}
            or wip_page.count(begin) != 1 or wip_page.count(end) != 1
            or wip_page.find(begin) >= wip_page.find(end)
            or not source_path.is_file()
            or "theorem physicalDifferentialAcceleration_selfSimilar_contraction\n"
                not in source_path.read_text(encoding="utf-8")):
        issues.append("Unvalidated intermediate Comparator selection")
    else:
        intermediate_descriptions[intermediate_name] = wip_page.split(begin, 1)[1].split(end, 1)[0].strip()
        modules[intermediate_name] = intermediate_module
if m007 and not all(name in modules for name in selected_names):
    begin = "<!-- M007_CANDIDATE_DESCRIPTION_BEGIN -->"
    end = "<!-- M007_CANDIDATE_DESCRIPTION_END -->"
    source_path = root / "AsteroidPairs/NewtonianEnclosingBall.lean"
    if (wip_page.count(begin) != 1 or wip_page.count(end) != 1
            or wip_page.find(begin) >= wip_page.find(end)
            or not source_path.is_file()
            or any("theorem " + n.rsplit(".", 1)[-1] + "\n" not in source_path.read_text(encoding="utf-8")
                   for n in selected_names)):
        issues.append("Unvalidated four-statement M007 intermediate selection")
    else:
        account = wip_page.split(begin, 1)[1].split(end, 1)[0].strip()
        for name in selected_names:
            intermediate_descriptions[name] = account
            modules[name] = "AsteroidPairs.NewtonianEnclosingBall"
for row in public_rows:
    if row.get("module") != modules.get(row.get("lean")):
        issues.append("formalization.yaml selected theorem/module mapping differs from the scientific chapter")
if not any(item.get("type") == "paper" and item.get("relationship") == "background" for item in meta.get("sources", [])):
    issues.append("formalization.yaml must identify a clearly distinguished scientific background source")
if not original_proofs or not original_proofs[0].get("contributors"):
    issues.append("formalization.yaml should credit non-author research direction using source contributors")
# The registry-facing metadata presents the current theorem on its own:
# do not require a cross-reference to an earlier candidate or external
# formalization merely because one exists. History remains in its archive.
if "previous Cartesian force coefficient" in json.dumps(meta, ensure_ascii=False):
    issues.append("formalization.yaml must not refer to a previous candidate")

if len(meta.get("project", {}).get("description", "")) > 6000:
    issues.append("formalization.yaml project description exceeds 6000 characters")
# Keep the existing theorem-specific packaging requirements while R059 is selected.
if selected_names == ["AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate"]:
    for phrase in ("(V₀+BT)T<D", "R(V₀+BT)+KT<H₀", "‖q(t)‖₂>R",
                   "NG₂(t)−NG₁(t)", "NG₁(t)=NG₂(t)=0",
                   "NanoDaandcon-ron", "**Intendedscientificaudience.**"):
        if phrase not in re.sub(r"\s+", "", meta.get("project", {}).get("description", "")):
            issues.append(f"formalization.yaml project.description missing theorem content: {phrase}")
# The registry description belongs to the selected theorem, not all of §1.1.
principal_results = main_result_rows(readme, issues)
issues.extend(main_result_issues({}, principal_results, selected_names,
    meta.get("project", {}).get("description", ""), {row["lean"] for row in results},
    intermediate_descriptions=intermediate_descriptions,
        reviewed_multi_selection=M007_SELECTION if m007 else ()))
if re.search(r"\bR\d{3}\b", readme):
    issues.append("The scientific README must use a descriptive main theorem title, not an Rxxx identifier")
for old_literal in ("Action #", "commit c5bf", "run 469"):
    if old_literal in meta.get("project", {}).get("description", ""):
        issues.append("Technical CI chronology must not appear in the formalization description")


# Chapter 5 is a remaining-work-only roadmap, not a second cumulative
# results catalogue. Previous cumulative prose is kept in the history file.
if "## 5. Research roadmap and open questions" not in roadmap_page:
    issues.append("Active roadmap chapter header missing")
for token in ("<!-- RESULT:", "### R059", "### R058", "**Verification:**"):
    if token in roadmap_page:
        issues.append(f"Active roadmap includes completed-result content: {token}")
if "This chapter contains **only unresolved scientific objectives**" not in roadmap_page:
    issues.append("Active roadmap must explicitly follow remaining-work-only policy")
if re.search(r"\bR059\b", roadmap_page):
    issues.append("Roadmap must contain future work only, without referring to the consolidated main theorem")

# Chapter 2 contains the designated target and achieved intermediate
# results, not a second list of future objectives. Prospective checklists
# are confined to the roadmap until the author designates new work.
for heading in ("### 2.1. Current research target", "### 2.2. Intermediate results"):
    if heading not in wip_page:
        issues.append(f"WIP chapter missing methodology section: {heading}")
if "<!-- ROADMAP:" in wip_page or "<!-- RESULT:" in wip_page:
    issues.append("WIP must not duplicate roadmap or result registry markers")
if re.search(r"(?m)^\s*[-*]?\s*\[ \]\s+", wip_page):
    issues.append("Undesignated prospective task checklist belongs in the roadmap, not WIP")


if any(k in meta for k in ("research_program", "research_results", "research_roadmap")) or "verification" in meta.get("status", {}):
    issues.append("formalization.yaml contains nonstandard project ledger/verification fields")

required_sections = ["## Table of contents", "## 1. Research overview and main results", "### 1.1. Main scientific results", "## 7. References"]
verification_chapter = verification_page
for section in ("### 4.2. Lean toolchain and build commands",
                "### 4.3. Palomar and independent statement verification",
                "#### 4.3.1. Newtonian close-approach exclusion on a guarded future window",
                "#### 4.3.2. Historical verification record",
                "### 4.4. Human direction and AI-generated mathematics",
                "### 4.5. Running independent verification"):
    if section not in verification_chapter:
        issues.append(f"Chapter 4 missing required verification section: {section}")
for artifact in ("docs/building-and-verification.md#42-lean-toolchain-and-build-commands",
                 "docs/building-and-verification.md#43-palomar-and-independent-statement-verification",
                 "docs/building-and-verification.md#432-historical-verification-record",
                 "docs/building-and-verification.md#44-human-direction-and-ai-generated-mathematics",
                 "docs/building-and-verification.md#45-running-independent-verification"):
    if artifact not in readme:
        issues.append(f"README table of contents omits Chapter 4 section: {artifact}")

for heading in required_sections:
    if heading not in readme:
        issues.append(f"README.md: missing required section {heading!r}")
for token in ("GPT-6", "Alessandro Odasso", "scientific community", "formalization.yaml"):
    if token not in readme:
        issues.append(f"README.md: missing governance/provenance marker {token!r}")
if (root / "PALOMAR.md").exists():
    issues.append("Obsolete PALOMAR.md should be removed; scientific description lives in formalization.yaml")

for r in results:
    path = root / r.get("file", "")
    if not path.is_file():
        issues.append(f"Result {r.get('id')} refers to absent Lean source")
        continue
    if not re.search(r"\btheorem\s+(?:[A-Za-z_][A-Za-z0-9_]*\.)*" + re.escape(r.get("lean", "").rsplit(".", 1)[-1]) + r"\b", path.read_text(encoding="utf-8")):
        issues.append(f"Result {r.get('id')} theorem not declared in {r.get('file')}")

# Preserve stable result IDs and exact theorem/source mappings across revisions.
# PR merge refs have the base branch at HEAD^1; ordinary commits have their
# previous state there. The one-time migration also reads the deleted ledger
# from Git history, never from the working tree.
def previous_text(path):
    p = subprocess.run(["git", "show", f"HEAD^1:{path}"], cwd=root,
                       capture_output=True, text=True, encoding="utf-8")
    return p.stdout if p.returncode == 0 else None

old_science = previous_text("docs/main-result-details.md")
old_ledger = previous_text("research-ledger.json")
if old_science and "<!-- RESULT:" in old_science:
    # Exact migration of the malformed draft-only identifiers found in the
    # pre-merge audit. Only the known historical parent is normalized; all
    # current documents and all other historical inputs use the strict parser.
    parent = subprocess.check_output(["git", "rev-parse", "HEAD^1"], cwd=root, text=True).strip()
    if parent == "4b84e01b3618287b8b265ad41d665c57db30c78c":
        old_science = re.sub(r"(?m)^(<!-- RESULT:)R([6-9]\\d)( -->)$", lambda m: m[1] + "R0" + m[2] + m[3], old_science)
        old_science = re.sub(r"(?m)^(- \\*\\*)R([6-9]\\d)( —)", lambda m: m[1] + "R0" + m[2] + m[3], old_science)
    old_results = result_rows(old_science, issues)
elif old_ledger:
    old_results = json.loads(old_ledger).get("research_results", [])
else:
    old_results = []

issues.extend(mapping_issues(old_results, results))

old_readme = previous_text("README.md")
# The previous accepted revision may predate the no-duplicates layout.
old_meta = previous_text("formalization.yaml")
if old_meta is None:
    old_lakefile = previous_text("lakefile.toml")
    if old_lakefile is not None:
        old_meta = previous_text(active_package_path(old_lakefile) + "/formalization.yaml")
if old_readme is not None:
    old_selected = [row["lean"] for row in json.loads(old_meta or "{}").get("alignment", {}).get("statements", [])]
    previous_principal = main_result_rows(old_readme, issues, old_selected[0] if len(old_selected) == 1 else None)
    # Accept an editorial revision only when the exact old description for
    # the same theorem survives in an unchanged archive, or in the Git
    # parent of an explicitly authorized exact unpublished-draft retirement.
    # Package integrity and the unique active selection are checked separately.
    archived_descriptions = set()
    previous_packages = previous_package_entries(root)
    retired_drafts = authorized_draft_retirements(previous_packages, current_package_entries(root))
    for path in previous_packages:
        if not path.endswith("/formalization.yaml"):
            continue
        old_package_text = previous_text(path)
        package_file = root / path
        if not old_package_text:
            continue
        if package_name(path) not in retired_drafts and (
            not package_file.is_file() or package_file.read_text(encoding="utf-8") != old_package_text
        ):
            continue
        old_package = json.loads(old_package_text)
        old_description = old_package.get("project", {}).get("description", "")
        for statement in old_package.get("alignment", {}).get("statements", []):
            archived_descriptions.add((statement.get("lean"), old_description))
    # Exact project-lead-authorized pre-merge completion of draft §1.1.2.
    # The weaker statement remains indexed and its description is preserved
    # in the unchanged R105 candidate. No accepted main result is removed.
    draft_upper = "AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_le"
    complete = "AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal"
    draft = previous_principal.get(draft_upper)
    promoted = principal_results.get(complete)
    if (draft is not None and promoted is not None
            and draft_upper not in principal_results
            and draft["number"] == promoted["number"] == "2"
            and selected_names == [complete]
            and (draft_upper, draft["description"]) in archived_descriptions
            and draft_upper in {row["lean"] for row in results}
            and previous_text("palomar/r105-common-displacement-stability/formalization.yaml") is not None):
        previous_principal = {name: row for name, row in previous_principal.items() if name != draft_upper}
    issues.extend(main_result_issues(previous_principal, principal_results, selected_names,
        meta.get("project", {}).get("description", ""), {row["lean"] for row in results},
        archived_descriptions, intermediate_descriptions=intermediate_descriptions,
        reviewed_multi_selection=M007_SELECTION if m007 else ()))


# Preserve actual completed individual checks, not pending selections.
# The historical ledger is used only when migrating from a pre-Markdown parent.
checked = comparator_checked_ids(verification_page, issues)
old_verification = previous_text("docs/building-and-verification.md") or ""
old_catalogue = previous_text("docs/results-catalogue.md") or ""
if old_ledger:
    old_checked = {
        row["id"] for row in json.loads(old_ledger).get("research_results", [])
        if row.get("verification") in ("historical-comparator", "compiled-and-comparator")
    }
elif "**Individually Comparator-checked results (cumulative):**" in old_verification:
    old_checked = comparator_checked_ids(old_verification, issues)
else:
    # Parent of this migration's editorial-fix commit may already have the
    # earlier prose-only Chapter 4 record (with no working-tree ledger).
    legacy = re.search(r"identifies \*\*((?:R\d{3,})(?:, R\d{3,})*)\*\* as historically individually Comparator-checked", old_verification)
    old_checked = set(legacy.group(1).split(", ")) if legacy else set()
    selected = re.search(r"\b(R\d{3,}) alone is the currently selected independently checked statement", old_verification)
    if selected:
        old_checked.add(selected.group(1))
    if not old_checked:
        issues.append("Unable to recover previous completed individual Comparator checks from Git history")

issues.extend(verification_issues(
    old_checked, checked, {row["id"] for row in results},
    historical_run_links(old_verification) | historical_run_links(old_catalogue),
    historical_run_links(verification_page),
))

old_active = milestone_ids(previous_text("docs/research-roadmap.md") or "")
old_archived = milestone_ids(previous_text("docs/research-roadmap-history.md") or "")
if old_ledger:
    old_active += [row["id"] for row in json.loads(old_ledger).get("research_roadmap", [])]
if not set(old_active + old_archived).issubset(set(roadmap + archived_roadmap)):
    issues.append("Previous roadmap IDs must remain active or preserved in the archived roadmap")

if (root / "research-ledger.json").exists():
    issues.append("Duplicate research ledger must not be retained; use canonical Markdown and Git history")

# README is a brief scientific entrypoint; cumulative Rxxx results live
# in the permanent scientific detail chapter, Mxxx objectives in the roadmap.
docs_required = [
    "docs/main-result-details.md", "docs/research-roadmap.md",
    "docs/scientific-audience.md", "docs/building-and-verification.md",
    "docs/work-in-progress.md", "docs/maintenance-rules.md",
    "docs/figures/r059-exclusion-window.svg",
    "docs/research-roadmap-history.md",
]
for rel in docs_required:
    if not (root / rel).is_file():
        issues.append(f"Missing documentation chapter or R059 figure: {rel}")
# The README should state the verified scientific result without repeating
# numbered CI runs. Those operational details belong in Chapter 4.
if "Newtonian close-approach exclusion on a guarded future window" not in readme or "NanoDa and con-ron" not in readme:
    issues.append("README must feature the independently verified main theorem")
if "Action #339" not in verification_page or "NanoDa and con-ron" not in verification_page:
    issues.append("Verification chapter must retain R059 independent Comparator evidence")
if "<!-- RESULT:" in readme or "<!-- ROADMAP:" in readme:
    issues.append("README must not duplicate historical result or roadmap markers")
toc = readme.split("## Table of contents", 1)[-1].split("## 1. Research overview and main results", 1)[0]
if "Appendix A" in toc or "results-catalogue.md" in toc:
    issues.append("The removed duplicate scientific appendix must not appear in the README table of contents")
if "results-catalogue.md" in readme:
    issues.append("The removed duplicate scientific appendix must not be linked from README")
if (root / "docs/results-catalogue.md").exists():
    issues.append("Duplicate scientific appendix must not be retained; integrate acquired mathematics in Chapter 1.2")
if "docs/main-result-details.md#12-scientific-details-and-supporting-lemmas" not in toc:
    issues.append("README TOC must link the permanent scientific detail chapter")


# Audit Markdown navigation and fragments across the complete active and
# historical documentation, not just file existence in the root TOC.
# Follow GitHub's heading slug convention for the chapter headings used here.
from urllib.parse import unquote
from collections import defaultdict

def github_heading_fragments(document):
    fragments = set()
    seen = defaultdict(int)
    for line in document.splitlines():
        match = re.match(r"^#{1,6}\s+(.+?)\s*$", line)
        if not match:
            continue
        heading = re.sub(r"<[^>]+>", "", match.group(1))
        heading = heading.replace(chr(96), "").replace("*", "").replace("_", "").lower()
        slug = "".join(c for c in heading if c.isalnum() or c in " _-").strip().replace(" ", "-")
        index = seen[slug]
        seen[slug] += 1
        fragments.add(f"{slug}-{index}" if index else slug)
    return fragments

doc_pages = [root / "README.md", *sorted((root / "docs").glob("*.md"))]
cached_headings = {}
for name, row in principal_results.items():
    heading = f"1.1.{row['number']}. {row['title']}"
    fragments = github_heading_fragments('#### ' + heading)
    if not any(f'[{heading}](#{fragment})' in toc for fragment in fragments):
        issues.append(f"README TOC omits principal result: {name}")

for doc_page in doc_pages:
    for raw_link in re.findall(r"\]\(([^)]+)\)", doc_page.read_text(encoding="utf-8")):
        if raw_link.startswith(("http:", "https:", "mailto:", "data:")):
            continue
        linked_path, separator, fragment = raw_link.partition("#")
        destination = (doc_page.parent / linked_path).resolve() if linked_path else doc_page.resolve()
        if not destination.is_file():
            issues.append(f"{doc_page.relative_to(root)}: broken local link to {raw_link}")
            continue
        if separator and destination.suffix.lower() == ".md":
            if destination not in cached_headings:
                cached_headings[destination] = github_heading_fragments(destination.read_text(encoding="utf-8"))
            if unquote(fragment) not in cached_headings[destination]:
                issues.append(f"{doc_page.relative_to(root)}: missing Markdown fragment {raw_link}")

# Every repository-local documentation target in the table of contents
# must point to a real file. GitHub heading anchors are editorially reviewed.
for destination in re.findall(r"\]\((docs/[^)#]+)(?:#[^)]*)?\)", readme):
    if not (root / destination).is_file():
        issues.append(f"README links to missing chapter: {destination}")

if issues:
    for issue in issues:
        print("Documentation consistency error:", issue, file=sys.stderr)
    sys.exit(1)
print(f"Documentation alignment OK: {len(results)} cumulative results, {len(roadmap)} roadmap items.")
