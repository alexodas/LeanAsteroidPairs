#!/usr/bin/env python3
"""Check README, R059 Palomar metadata, and the internal research ledger.

This is a packaging/documentation check, not a substitute for Lean, Comparator,
scientific assessment or peer review.
"""
from pathlib import Path
import json
import os
import re
import subprocess
import sys

root = Path(__file__).resolve().parent.parent
readme = (root / "README.md").read_text(encoding="utf-8")
results_page = (root / "docs/main-result-details.md").read_text(encoding="utf-8")
roadmap_page = (root / "docs/research-roadmap.md").read_text(encoding="utf-8")
verification_page = (root / "docs/building-and-verification.md").read_text(encoding="utf-8")
wip_page = (root / "docs/work-in-progress.md").read_text(encoding="utf-8")
meta = json.loads((root / "formalization.yaml").read_text(encoding="utf-8"))
comparator = json.loads((root / "comparator.json").read_text(encoding="utf-8"))
ledger = json.loads((root / "research-ledger.json").read_text(encoding="utf-8"))
results = ledger.get("research_results", [])
roadmap = ledger.get("research_roadmap", [])
issues = []

# Registry-facing scientific metadata should use the descriptive theorem
# title, not internal Rxxx milestone identifiers. The historical ledger and
# sole selected Comparator declaration remain authoritative separately.
metadata_ids = set(re.findall(r"\bR\d{3}\b", json.dumps(meta, ensure_ascii=False)))
if metadata_ids:
    issues.append(f"formalization.yaml must not use internal result IDs: {sorted(metadata_ids)}")
original_proofs = [src for src in meta.get("sources", []) if src.get("type") == "original-proof"]
if len(original_proofs) != 1:
    issues.append("formalization.yaml must cite exactly one selected original Lean proof")
if "Newtonian Close-Approach Exclusion" not in meta.get("project", {}).get("name", ""):
    issues.append("formalization.yaml needs the descriptive main theorem title")

# Like the focused Palomar metadata of the reference project, publish only
# the selected theorem in alignment, while preserving all historical results
# separately in research-ledger.json.
public_alignment = meta.get("alignment", {})
public_rows = public_alignment.get("statements", [])
selected_names = comparator.get("theorem_names", [])
if [row.get("lean") for row in public_rows] != selected_names:
    issues.append("formalization.yaml alignment must contain exactly the selected Comparator theorem")
if public_alignment.get("namespace") != "AsteroidPairs.RelativeModel":
    issues.append("formalization.yaml alignment namespace must match the selected theorem")
modules = {row.get("lean"): row.get("module") for row in results}
for row in public_rows:
    if row.get("module") != modules.get(row.get("lean")):
        issues.append("formalization.yaml selected theorem/module mapping differs from the internal ledger")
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
    issues.append("formalization.yaml detailed R059 description exceeds 6000 characters")
for phrase in ("(V₀+BT)T < D", "R(V₀+BT)+KT < H₀", "‖q(t)‖₂>R",
               "NG₂(t)−NG₁(t)", "NG₁(t)=NG₂(t)=0",
               "NanoDa and con-ron", "**Intended scientific audience.**"):
    if phrase not in meta.get("project", {}).get("description", ""):
        issues.append(f"formalization.yaml project.description missing theorem content: {phrase}")
# The public scientific Main Result and the registry abstract must remain
# verbatim synchronized; no CI run or SHA belongs in that summary.
start, end = "<!-- MAIN_RESULT_DESCRIPTION_BEGIN -->", "<!-- MAIN_RESULT_DESCRIPTION_END -->"
if readme.count(start) != 1 or readme.count(end) != 1:
    issues.append("Main Result description delimiters missing or duplicated")
else:
    executive_summary = readme.split(start, 1)[1].split(end, 1)[0].strip()
    if executive_summary != meta.get("project", {}).get("description", "").strip():
        issues.append("Main Result and formalization.yaml project.description differ")
if re.search(r"\bR\d{3}\b", readme):
    issues.append("The scientific README must use a descriptive main theorem title, not an Rxxx identifier")
for old_literal in ("Action #", "commit c5bf", "run 469"):
    if old_literal in meta.get("project", {}).get("description", ""):
        issues.append("Technical CI chronology must not appear in the formalization description")


def check_ids(label, registry, marker):
    ids = [r.get("id") for r in registry]
    if any(not isinstance(x, str) or not x for x in ids) or len(ids) != len(set(ids)):
        issues.append(f"{label}: IDs must be nonempty and unique")
    for filename, source in ([("docs/main-result-details.md", results_page)] if label == "results" else [("docs/research-roadmap.md", roadmap_page)]):
        found = re.findall(r"<!--\s*" + re.escape(marker) + r":([A-Za-z0-9_-]+)\s*-->", source)
        if found != ids:
            issues.append(f"{filename}: {label} markers mismatch registry/order: {found} != {ids}")
        for row in registry:
            identifier = row.get("id", "")
            start_token = f"<!-- {marker}:{identifier} -->"
            if start_token not in source:
                continue
            section = source.split(start_token, 1)[1]
            section = re.split(r"<!--\s*(?:RESULT|ROADMAP):", section, 1)[0]
            if label == "results":
                if row.get("lean", "") not in section:
                    issues.append(f"{filename}: {identifier} missing exact Lean theorem name")
                if row.get("file", "") not in section:
                    issues.append(f"{filename}: {identifier} missing source-file reference")
            else:
                expected_heading = f"### {identifier} — {row.get('title', '')}"
                if expected_heading not in section:
                    issues.append(f"{filename}: {identifier} title disagrees with active roadmap ledger")

check_ids("results", results, "RESULT")
check_ids("roadmap", roadmap, "ROADMAP")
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


if len(results) != len(ledger.get("alignment", {}).get("statements", [])):
    issues.append("research-ledger.json alignment is incomplete")
if any(k in meta for k in ("research_program", "research_results", "research_roadmap")) or "verification" in meta.get("status", {}):
    issues.append("formalization.yaml contains nonstandard project ledger/verification fields")

required_sections = ["## Table of contents", "## 1. Research overview and main result", "### 1.1. Newtonian close-approach exclusion", "#### 1.1.1. Visual summary", "## 7. References"]
verification_chapter = verification_page
for section in ("### 4.2. Lean toolchain and build commands",
                "### 4.3. Palomar and independent statement verification",
                "#### 4.3.1. Newtonian close-approach exclusion on a guarded future window",
                "### 4.4. Human direction and AI-generated mathematics",
                "### 4.5. Running independent verification"):
    if section not in verification_chapter:
        issues.append(f"Chapter 4 missing required verification section: {section}")
for artifact in ("docs/building-and-verification.md#42-lean-toolchain-and-build-commands",
                 "docs/building-and-verification.md#43-palomar-and-independent-statement-verification",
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
    if r.get("verification") in ("compiled-and-comparator", "pending-comparator"):
        if r.get("lean") not in comparator.get("theorem_names", []):
            issues.append(f"Result {r.get('id')}: active Comparator claim not selected")
    elif r.get("verification") in ("compiled-only", "pending-ci", "historical-comparator"):
        if r.get("lean") in comparator.get("theorem_names", []):
            issues.append(f"Result {r.get('id')}: inactive result selected")
    else:
        issues.append(f"Result {r.get('id')}: unrecognized verification status")
if [r.get("lean") for r in results if r.get("verification") in ("compiled-and-comparator", "pending-comparator")] != comparator.get("theorem_names", []):
    issues.append("Active Comparator config and result registry disagree")
aligned = {x.get("lean"): x.get("module") for x in ledger.get("alignment", {}).get("statements", [])}
for r in results:
    if aligned.get(r.get("lean")) != r.get("module"):
        issues.append(f"Result {r.get('id')}: formalization alignment mismatch")

# For pull-request merge refs, HEAD^1 is the base branch; for ordinary pushes
# HEAD^ is the previous state. With checkout fetch-depth=2, compare the earlier
# registry when it exists and forbid silent deletion/reordering of old results.
previous = None
for old_path in ("research-ledger.json", "formalization.yaml"):
    try:
        p = subprocess.run(
            ["git", "show", f"HEAD^1:{old_path}"],
            cwd=root, capture_output=True, text=True, check=True
        )
        previous = json.loads(p.stdout)
        break
    except (OSError, subprocess.CalledProcessError, json.JSONDecodeError):
        continue
if previous and isinstance(previous.get("research_results"), list):
    old_results = previous["research_results"]
    old_ids = [r.get("id") for r in old_results]
    new_ids = [r.get("id") for r in results]
    if new_ids[:len(old_ids)] != old_ids:
        issues.append("Cumulative ledger violation: previous research results removed/reordered")
    for old in old_results:
        current = next((r for r in results if r.get("id") == old.get("id")), None)
        if current and (current.get("lean"), current.get("file")) != (old.get("lean"), old.get("file")):
            issues.append(f"Result {old.get('id')}: existing theorem/file mapping changed")
if previous and isinstance(previous.get("research_roadmap"), list):
    old_ids = [r.get("id") for r in previous["research_roadmap"]]
    new_ids = [r.get("id") for r in roadmap]
    if not set(old_ids).issubset(set(new_ids)):
        issues.append("Roadmap entries must be preserved (mark completed/superseded instead of deleting)")


# README is a brief scientific entrypoint; cumulative Rxxx results live
# in the permanent scientific detail chapter, Mxxx objectives in the roadmap.
docs_required = [
    "docs/main-result-details.md", "docs/research-roadmap.md",
    "docs/scientific-audience.md", "docs/building-and-verification.md",
    "docs/work-in-progress.md", "docs/maintenance-rules.md",
    "docs/figures/r059-exclusion-window.svg",
    "palomar/r059-newtonian-exclusion/Challenge.lean",
    "palomar/r059-newtonian-exclusion/Solution.lean",
    "palomar/r059-newtonian-exclusion/formalization.yaml",
    "palomar/r059-newtonian-exclusion/comparator.json",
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
toc = readme.split("## Table of contents", 1)[-1].split("## 1. Research overview and main result", 1)[0]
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
