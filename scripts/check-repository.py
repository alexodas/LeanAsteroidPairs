#!/usr/bin/env python3
"""Static metadata/source checks; Lean and Comparator are authoritative."""
from pathlib import Path
import json
import re
import sys
import subprocess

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
active_rows = [
    row for row in ledger.get("research_results", [])
    if row.get("verification") in ("compiled-and-comparator", "pending-comparator")
]
expected = [row.get("lean") for row in active_rows]
if len(expected) != 1:
    issues.append("exactly one active Comparator result is required")
if len(active_rows) == 1 and active_rows[0].get("id") != "R058":
    issues.append("the sole active Comparator result must be R058, not the former R053 target")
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
# Palomar checks every tracked regular .lean file, not just the
# theorem sources used by Comparator. Keep header and size guards here.
tracked = subprocess.check_output(
    ["git", "ls-files", "-z", "--", "*.lean"], cwd=root
).decode("utf-8").split("\0")
for rel in (name for name in tracked if name):
    lean_file = root / rel
    if lean_file.is_symlink():
        issues.append(f"Palomar forbids Lean source symlinks: {rel}")
        continue
    if not lean_file.is_file():
        issues.append(f"Palomar requires a regular source file: {rel}")
        continue
    lean_text = lean_file.read_text(encoding="utf-8")
    if rel != "lakefile.lean" and not lean_text.startswith("module\n"):
        issues.append(f"Palomar Lean module header missing: {rel}")
    if len(lean_text.splitlines()) > 10000:
        issues.append(f"Palomar 10000-line source limit exceeded: {rel}")

if "external_kernels" in config:
    issues.append("external_kernels must be registered in temporary config only")
if (root / "lean-toolchain").read_text().strip() != "leanprover/lean4:v4.35.0":
    issues.append("wrong toolchain")
challenge = (root / "Challenge.lean").read_text()
solution = (root / "Solution.lean").read_text()
# Palomar's trusted Challenge source closure must import only pinned
# allowlisted libraries. A candidate-local Challenge.* helper is forbidden
# even when it has faithful definitions and no substantive proof imports.
observed_challenge_imports = re.findall(
    r"^\s*(?:public\s+)?import\s+(\S+)", challenge, re.M)
if observed_challenge_imports != ["Mathlib"]:
    issues.append("Palomar Challenge must import Mathlib only, without local modules")
if (root / "Challenge").exists():
    issues.append("obsolete local Challenge support directory must be removed")
if not challenge.startswith("module\n"):
    issues.append("Challenge must begin with the Lean module header")
if len(challenge.splitlines()) > 1000 or len(challenge.encode("utf-8")) > 100 * 1024:
    issues.append("Palomar Challenge exceeds the 1000-line / 100 KiB cap")
if len(re.findall(r"(?m)^\s*sorry\s*$", challenge)) != 1:
    issues.append("Challenge must contain exactly one theorem placeholder")
# Two imported-definition boundaries from the original substantive
# source hierarchy. These hints affect only elaboration-time reducer
# metadata; the independent Comparator checks all resulting declarations.
expected_height_bridges = [
    ("AsteroidPairs.euclideanRadius", "0"),
    ("AsteroidPairs.NewtonianPointSource.exactDifferentialAcceleration", "0"),
]
observed_height_bridges = re.findall(
    r"open Lean in\nrun_cmd do\n\s+modifyEnv fun env =>\n\s+Lean\.setDefHeightOverride env `([A-Za-z0-9_.]+) (\d+)",
    challenge,
)
if observed_height_bridges != expected_height_bridges:
    issues.append("missing or modified exact imported-definition height boundaries")
if len(re.findall(r"(?m)^\s*run_cmd\s+do\s*$", challenge)) != 2:
    issues.append("only the two documented nonlogical height commands are allowed")
if not re.search(r"\btheorem\s+CorrelatedRelativeAdmissibility\.uniform_force_lipschitz_explicit_of_anchors\b", challenge):
    issues.append("R058 theorem declaration missing from Challenge")
if re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", solution, re.M) != ["AsteroidPairs.QuantitativeNewtonianLipschitz"]:
    issues.append("Solution must import the actual substantive R058 proof module")
for theorem in expected:
    if not re.search(r"\btheorem\s+(?:[A-Za-z_][A-Za-z0-9_]*\.)*" + re.escape(theorem.rsplit(".", 1)[-1]) + r"\b", challenge):
        issues.append("missing Challenge declaration: " + theorem)
# Guard the exact R058 challenge surface, not just the theorem name:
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
    # The explicit coefficient is a *defined* number, not a
    # postulated unit-field Lipschitz constant or an opaque substitute.
    ("AsteroidPairs/QuantitativeNewtonianLipschitz.lean",
     "noncomputable def NewtonianPointSource.clearanceLipschitzCoefficient"),
]
for file_path, marker in challenge_declarations:
    exact = exact_declaration(file_path, marker)
    if exact and exact not in challenge:
        issues.append(f"Challenge definition differs from source: {file_path} / {marker}")
    if exact and challenge.count(exact) != 1:
        issues.append(f"Challenge declaration not unique: {file_path} / {marker}")

# Verify that the selected R058 theorem's *whole statement*, including
# every hypothesis and its explicit quantitative coefficient, is copied
# verbatim from the genuine substantive Lean proof source. Neither an
# imported fake theorem nor a shorter statement is accepted.
r058_source = (root / "AsteroidPairs/QuantitativeNewtonianLipschitz.lean").read_text(
    encoding="utf-8"
)
r058_marker = "theorem CorrelatedRelativeAdmissibility.uniform_force_lipschitz_explicit_of_anchors"
r058_start = r058_source.find(r058_marker)
r058_end = r058_source.find(" := by", r058_start) if r058_start >= 0 else -1
if r058_start < 0 or r058_end < 0 or r058_source[r058_start:r058_end] not in challenge:
    issues.append("R058 Challenge theorem statement differs from substantive source")

modules = sorted((root / "AsteroidPairs").rglob("*.lean"))
imports = re.findall(r"^(?:public\s+)?import\s+(AsteroidPairs\.\S+)", (root / "AsteroidPairs.lean").read_text(), re.M)
expectedImports = ["AsteroidPairs." + str(p.relative_to(root / "AsteroidPairs").with_suffix("")).replace("/", ".") for p in modules]
if sorted(imports) != sorted(expectedImports):
    issues.append("root module does not import EVERY substantive Lean source")
if issues:
    print("\n".join(issues), file=sys.stderr)
    sys.exit(1)
print(f"Metadata and complete source coverage validated ({len(modules)} substantive modules).")
