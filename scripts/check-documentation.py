#!/usr/bin/env python3
"""Check the README, short Palomar notes and internal research ledger.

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
palomar = (root / "PALOMAR.md").read_text(encoding="utf-8")
meta = json.loads((root / "formalization.yaml").read_text(encoding="utf-8"))
comparator = json.loads((root / "comparator.json").read_text(encoding="utf-8"))
ledger = json.loads((root / "research-ledger.json").read_text(encoding="utf-8"))
results = ledger.get("research_results", [])
roadmap = ledger.get("research_roadmap", [])
issues = []

# The Registry metadata presents the one currently selected theorem,
# not the cumulative Rxxx research programme. Keep history in README
# and the internal ledger, never in the public Palomar abstract.
metadata_ids = set(re.findall(r"\bR\d{3}\b", json.dumps(meta, ensure_ascii=False)))
if metadata_ids != {"R058"}:
    issues.append(f"formalization.yaml must discuss only the selected R058 theorem: {sorted(metadata_ids)}")
if [src.get("title", "") for src in meta.get("sources", []) if "R058" in src.get("title", "")] != [
    src.get("title", "") for src in meta.get("sources", [])
]:
    issues.append("formalization.yaml should cite only the selected R058 proof as a source")
if len(meta.get("project", {}).get("description", "")) > 1200:
    issues.append("formalization.yaml public abstract should be concise (<= 1200 characters)")


def check_ids(label, registry, marker):
    ids = [r.get("id") for r in registry]
    if any(not isinstance(x, str) or not x for x in ids) or len(ids) != len(set(ids)):
        issues.append(f"{label}: IDs must be nonempty and unique")
    for filename, source in [("README.md", readme)]:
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
                if row.get("title", "").lower().split(" ")[0] not in section.lower():
                    # Headings may be edited; stable roadmap marker is authoritative.
                    pass

check_ids("results", results, "RESULT")
check_ids("roadmap", roadmap, "ROADMAP")
if "<!-- RESULT:" in palomar or "<!-- ROADMAP:" in palomar:
    issues.append("PALOMAR.md must not duplicate the Rxxx or milestone ledger")
if len(results) != len(ledger.get("alignment", {}).get("statements", [])):
    issues.append("research-ledger.json alignment is incomplete")
if any(k in meta for k in ("research_program", "research_results", "research_roadmap")) or "verification" in meta.get("status", {}):
    issues.append("formalization.yaml contains nonstandard project ledger/verification fields")

required_sections = {
    "README.md": ["## Executive summary", "## Results acquired", "## Roadmap", "## Methodology"],
    "PALOMAR.md": ["# LeanAsteroidPairs", "## Submission context", "**Provenance and review:**"],
}
for filename, source in [("README.md", readme), ("PALOMAR.md", palomar)]:
    for heading in required_sections[filename]:
        if heading not in source:
            issues.append(f"{filename}: missing required section {heading!r}")
    for token in ("GPT-6", "Alessandro Odasso", "scientific community", "formalization.yaml"):
        if token not in source:
            issues.append(f"{filename}: missing governance/provenance marker {token!r}")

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

if issues:
    for issue in issues:
        print("Documentation consistency error:", issue, file=sys.stderr)
    sys.exit(1)
print(f"Documentation alignment OK: {len(results)} cumulative results, {len(roadmap)} roadmap items.")
