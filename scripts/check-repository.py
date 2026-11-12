#!/usr/bin/env python3
"""Static metadata/source checks; Lean and Comparator are authoritative."""
from pathlib import Path
import json
import re
import sys

root = Path(__file__).resolve().parent.parent
config = json.loads((root / "comparator.json").read_text())
meta = json.loads((root / "formalization.yaml").read_text())
issues = []
expected = [
  "AsteroidPairs.no_close_slow_from_angular_budget",
  "AsteroidPairs.no_close_slow_for_all_models",
  "AsteroidPairs.central_gravity_torque_zero",
  "AsteroidPairs.relative_torque_cancels_gravity",
  "AsteroidPairs.hasDerivAt_crossProduct",
  "AsteroidPairs.norm_variation_le_of_bounded_derivative",
  "AsteroidPairs.euclidean_cross_norm_le",
]
if (config.get("challenge_module"), config.get("solution_module")) != ("Challenge", "Solution"):
    issues.append("wrong Comparator module names")
if config.get("theorem_names") != expected:
    issues.append("wrong Comparator theorem list")
if config.get("definition_names") != []:
    issues.append("unexpected Comparator definition list")
if meta.get("status", {}).get("axioms") != config.get("permitted_axioms"):
    issues.append("axioms mismatch metadata / Comparator")
if [x.get("lean") for x in meta.get("alignment", {}).get("statements", [])] != [r.get("lean") for r in meta.get("research_results", [])]:
    issues.append("formalization alignment must cover the complete cumulative result ledger")
if "external_kernels" in config:
    issues.append("external_kernels must be registered in temporary config only")
if (root / "lean-toolchain").read_text().strip() != "leanprover/lean4:v4.35.0":
    issues.append("wrong toolchain")
challenge = (root / "Challenge.lean").read_text()
solution = (root / "Solution.lean").read_text()
if re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", challenge, re.M) != ["Mathlib"]:
    issues.append("Challenge must import only Mathlib")
if re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", solution, re.M) != ["AsteroidPairs.AngularMomentum", "AsteroidPairs.RelativeDynamics", "AsteroidPairs.AngularMomentumEvolution", "AsteroidPairs.AngularMomentumBudget", "AsteroidPairs.EuclideanGeometry"]:
    issues.append("Solution must import substantive proof module")
for theorem in expected:
    if not re.search(r"\btheorem\s+" + re.escape(theorem.rsplit(".", 1)[-1]) + r"\b", challenge):
        issues.append("missing Challenge declaration: " + theorem)
modules = sorted((root / "AsteroidPairs").rglob("*.lean"))
imports = re.findall(r"^import\s+(AsteroidPairs\.\S+)", (root / "AsteroidPairs.lean").read_text(), re.M)
expectedImports = ["AsteroidPairs." + str(p.relative_to(root / "AsteroidPairs").with_suffix("")).replace("/", ".") for p in modules]
if sorted(imports) != sorted(expectedImports):
    issues.append("root module does not import EVERY substantive Lean source")
if issues:
    print("\n".join(issues), file=sys.stderr)
    sys.exit(1)
print(f"Metadata and complete source coverage validated ({len(modules)} substantive modules).")
