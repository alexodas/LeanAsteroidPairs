#!/usr/bin/env python3
"""Static metadata/source checks; Lean and Comparator are authoritative."""
from pathlib import Path
import json
import re
import sys

root = Path(__file__).resolve().parent.parent
config = json.loads((root / "comparator.json").read_text())
meta = json.loads((root / "formalization.yaml").read_text())
ledger = json.loads((root / "research-ledger.json").read_text())
issues = []
# Palomar standard v0.4: the Rxxx research ledger is separate from this metadata.
official_fields = {
    "version", "project", "repository", "classification", "sources",
    "related_formalizations", "status", "automation", "fidelity",
    "review", "alignment", "acknowledgements"
}
extra = set(meta) - official_fields
if extra:
    issues.append(f"formalization.yaml has nonstandard fields: {sorted(extra)}")
if meta.get("version") != "v0.4":
    issues.append("formalization.yaml must identify the v0.4 standard")
if "verification" in meta.get("status", {}):
    issues.append("status.verification is not part of the official standard")
if not meta.get("project", {}).get("authors") or not meta.get("sources") or not meta.get("automation", {}).get("methods") or not meta.get("review", {}).get("status"):
    issues.append("missing required Palomar provenance/automation/review data")
# The active, singular Comparator selection must agree with the append-only
# result ledger. Historical checks remain recorded but are not active.
expected = [
    row.get("lean")
    for row in ledger.get("research_results", [])
    if row.get("verification") in ("compiled-and-comparator", "pending-comparator")
]
if len(expected) != 1:
    issues.append("exactly one active Comparator result is required")
if (config.get("challenge_module"), config.get("solution_module")) != ("Challenge", "Solution"):
    issues.append("wrong Comparator module names")
if config.get("theorem_names") != expected:
    issues.append("wrong Comparator theorem list")
if config.get("definition_names") != []:
    issues.append("unexpected Comparator definition list")
if meta.get("status", {}).get("axioms") != config.get("permitted_axioms"):
    issues.append("axioms mismatch metadata / Comparator")
if [x.get("lean") for x in ledger.get("alignment", {}).get("statements", [])] != [r.get("lean") for r in ledger.get("research_results", [])]:
    issues.append("internal registry alignment must cover the complete cumulative result ledger")
if "external_kernels" in config:
    issues.append("external_kernels must be registered in temporary config only")
if (root / "lean-toolchain").read_text().strip() != "leanprover/lean4:v4.35.0":
    issues.append("wrong toolchain")
challenge = (root / "Challenge.lean").read_text()
solution = (root / "Solution.lean").read_text()
# The 6-file challenge dependency closure is independent of the
# substantive proof library, with module boundaries matching the
# origins of its exact source definitions. Only its leaf imports Mathlib.
challenge_import_chain = {
    "Challenge/RelativeDynamics.lean": ["Mathlib"],
    "Challenge/NewtonianPointSourceTide.lean": ["Challenge.RelativeDynamics"],
    "Challenge/FinitePointSourceTide.lean": ["Challenge.NewtonianPointSourceTide"],
    "Challenge/ConfigurableNG.lean": ["Challenge.FinitePointSourceTide"],
    "Challenge/CorrelatedAdmissibility.lean": ["Challenge.ConfigurableNG"],
    "Challenge.lean": ["Challenge.CorrelatedAdmissibility"],
}
challenge_parts = {}
for challenge_path, allowed_imports in challenge_import_chain.items():
    part = (root / challenge_path).read_text(encoding="utf-8")
    challenge_parts[challenge_path] = part
    observed_imports = re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", part, re.M)
    if observed_imports != allowed_imports:
        issues.append(f"{challenge_path}: forbidden or unexpected imports {observed_imports}")
if sum(len(re.findall(r"\bsorry\b", part)) for part in challenge_parts.values()) != 1:
    issues.append("challenge hierarchy must contain exactly one theorem placeholder")
if not re.search(r"\btheorem\s+CorrelatedRelativeAdmissibility\.exists_uniform_arbitrary_family_anchored_lipschitz\b", challenge):
    issues.append("R053 challenge theorem declaration absent from root")
if re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", solution, re.M) != ["AsteroidPairs.UniformAnchoredFamily"]:
    issues.append("Solution must import substantive proof module")
for theorem in expected:
    if not re.search(r"\btheorem\s+(?:[A-Za-z_][A-Za-z0-9_]*\.)*" + re.escape(theorem.rsplit(".", 1)[-1]) + r"\b", challenge):
        issues.append("missing Challenge declaration: " + theorem)
# Guard the exact R053 challenge surface, not just the theorem name:
# no silently pruned source fields, artificial opaque substitutes or
# weakened hypotheses. Independent kernels still decide proof validity.
def exact_declaration(path, marker):
    source = (root / path).read_text(encoding="utf-8")
    start = source.find(marker)
    if start < 0:
        issues.append(f"source declaration not found in {path}: {marker}")
        return ""
    end = source.find("\n\n", start)
    if end < 0:
        issues.append(f"source declaration boundary not found in {path}: {marker}")
        return ""
    return source[start:end].strip()

challenge_declarations = [
    ("AsteroidPairs/RelativeDynamics.lean", "abbrev Vec3 := Fin 3 → ℝ"),
    ("AsteroidPairs/RelativeDynamics.lean", "noncomputable def euclideanRadius"),
    ("AsteroidPairs/NewtonianPointSourceTide.lean", "structure NewtonianPointSource where"),
    ("AsteroidPairs/NewtonianPointSourceTide.lean", "noncomputable def NewtonianPointSource.accelerationField"),
    ("AsteroidPairs/NewtonianPointSourceTide.lean", "noncomputable def NewtonianPointSource.exactDifferentialAcceleration"),
    ("AsteroidPairs/FinitePointSourceTide.lean", "noncomputable def NewtonianPointSource.finiteDifferentialAcceleration"),
    ("AsteroidPairs/ConfigurableNG.lean", "structure NonGravitationalConfiguration where"),
    ("AsteroidPairs/CorrelatedAdmissibility.lean", "structure CoupledRelativeScenario where"),
    ("AsteroidPairs/CorrelatedAdmissibility.lean", "structure CorrelatedRelativeAdmissibility where"),
]
challenge_placement = [
    "Challenge/RelativeDynamics.lean",
    "Challenge/RelativeDynamics.lean",
    "Challenge/NewtonianPointSourceTide.lean",
    "Challenge/NewtonianPointSourceTide.lean",
    "Challenge/NewtonianPointSourceTide.lean",
    "Challenge/FinitePointSourceTide.lean",
    "Challenge/ConfigurableNG.lean",
    "Challenge/CorrelatedAdmissibility.lean",
    "Challenge/CorrelatedAdmissibility.lean",
]
for (file_path, marker), challenge_path in zip(challenge_declarations, challenge_placement):
    exact = exact_declaration(file_path, marker)
    if exact and exact not in challenge_parts[challenge_path]:
        issues.append(f"Challenge definition differs from source: {file_path} / {marker}")
    if exact and challenge_parts[challenge_path].count(exact) != 1:
        issues.append(f"Challenge declaration not unique: {challenge_path} / {marker}")

r053_source = (root / "AsteroidPairs/UniformAnchoredFamily.lean").read_text(encoding="utf-8")
r053_marker = "theorem CorrelatedRelativeAdmissibility.exists_uniform_arbitrary_family_anchored_lipschitz"
r053_start = r053_source.find(r053_marker)
r053_end = r053_source.find(" := by", r053_start) if r053_start >= 0 else -1
if r053_start < 0 or r053_end < 0 or r053_source[r053_start:r053_end] not in challenge:
    issues.append("R053 Challenge theorem statement differs from substantive source")

modules = sorted((root / "AsteroidPairs").rglob("*.lean"))
imports = re.findall(r"^(?:public\s+)?import\s+(AsteroidPairs\.\S+)", (root / "AsteroidPairs.lean").read_text(), re.M)
expectedImports = ["AsteroidPairs." + str(p.relative_to(root / "AsteroidPairs").with_suffix("")).replace("/", ".") for p in modules]
if sorted(imports) != sorted(expectedImports):
    issues.append("root module does not import EVERY substantive Lean source")
if issues:
    print("\n".join(issues), file=sys.stderr)
    sys.exit(1)
print(f"Metadata and complete source coverage validated ({len(modules)} substantive modules).")
