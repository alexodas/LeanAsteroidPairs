#!/usr/bin/env python3
"""Static metadata/source checks; Lean and Comparator are authoritative."""
from pathlib import Path
import json
import re
import sys
import subprocess
from package_history import (
    previous_package_entries, current_package_entries, archive_issues,
    package_layout_issues, active_package_dir, candidate_metadata_issues,
    M007_PACKAGE, M007_SELECTION,
)

root = Path(__file__).resolve().parent.parent
issues = []
# Lake selects the active package directly; never maintain duplicate root inputs.
# Preserve ALL tracked artifacts of every previously finalized package.
try:
    previous_packages = previous_package_entries(root)
    current_packages = current_package_entries(root)
    issues.extend(archive_issues(previous_packages, current_packages))
    issues.extend(package_layout_issues(current_packages))
    issues.extend(candidate_metadata_issues(root, current_packages))
    active = active_package_dir(root, current_packages)
    config = json.loads((active / "comparator.json").read_text(encoding="utf-8"))
    meta = json.loads((active / "formalization.yaml").read_text(encoding="utf-8"))
except (OSError, ValueError, subprocess.CalledProcessError) as exc:
    raise SystemExit(f"Cannot validate candidate package history or selection: {exc}")
if (root / "PALOMAR.md").exists():
    issues.append("obsolete PALOMAR.md must be absent; description now lives in metadata")
# Palomar standard v0.4: scientific result history is separate from this metadata.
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
# The active Comparator selection is declared in the active metadata.
# Keep a reviewed statement-specific trust-boundary check for each candidate.
expected = [row.get("lean") for row in meta.get("alignment", {}).get("statements", [])]
m007 = active.name == M007_PACKAGE and expected == M007_SELECTION
if (not m007 and len(expected) != 1) or not all(isinstance(n, str) and re.fullmatch(r"[A-Za-z0-9_.]+", n) for n in expected):
    issues.append("Palomar alignment must select one valid declaration or the exact reviewed M007 group")
    expected = []
if (config.get("challenge_module"), config.get("solution_module")) != ("Challenge", "Solution"):
    issues.append("wrong Comparator module names")
if config.get("theorem_names") != expected:
    issues.append("wrong Comparator theorem list")
if config.get("definition_names") != []:
    issues.append("unexpected Comparator definition list")
if meta.get("status", {}).get("axioms") != config.get("permitted_axioms"):
    issues.append("axioms mismatch metadata / Comparator")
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
challenge = (active / "Challenge.lean").read_text(encoding="utf-8")
solution = (active / "Solution.lean").read_text(encoding="utf-8")
# Palomar's trusted Challenge source closure must import only pinned
# allowlisted libraries. A candidate-local Challenge.* helper is forbidden
# even when it has faithful definitions and no substantive proof imports.
observed_challenge_imports = re.findall(
    r"^\s*(?:public\s+)?import\s+(\S+)", challenge, re.M)
if observed_challenge_imports != ["Mathlib"]:
    issues.append("Palomar Challenge must import Mathlib only, without local modules")
if (root / "Challenge").exists() or (active / "Challenge").exists():
    issues.append("obsolete local Challenge support directory must be removed")
if not challenge.startswith("module\n"):
    issues.append("Challenge must begin with the Lean module header")
if len(challenge.splitlines()) > 1000 or len(challenge.encode("utf-8")) > 100 * 1024:
    issues.append("Palomar Challenge exceeds the 1000-line / 100 KiB cap")
if len(re.findall(r"(?m)^\s*sorry\s*$", challenge)) != len(expected):
    issues.append("Challenge must contain exactly one placeholder per selected theorem")
# Candidate-specific checks are deliberately fail-closed. A new active theorem
# needs a reviewed profile of its actual trusted definitions and signature;
# the independent Comparator is still mandatory. The archive discovery and
# preservation checks above do not need to be changed for new candidates.
if expected == ["AsteroidPairs.RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate"]:
    # R059's challenge contains only actual source definitions and the
    # exact substantive theorem signature. A single theorem placeholder is
    # allowed only in Challenge; any substitute field/definition is rejected.
    # Exactly two Lean definition-height annotations mirror the fact that
    # the substantive Cartesian Newtonian field imports these two original
    # definitions rather than redeclaring them in the same source module.
    # They only affect reducer-height metadata for subsequent declarations;
    # neither statement, body nor axiom dependencies are modified.
    expected_height_bridges = [
        ("AsteroidPairs.toPhysicalVec3", "0"),
        ("AsteroidPairs.physicalNewtonianAcceleration", "0"),
    ]
    observed_height_bridges = re.findall(
        r"open Lean in\nrun_cmd do\n\s+modifyEnv fun env =>\n\s+Lean\.setDefHeightOverride env `([A-Za-z0-9_.]+) (\d+)",
        challenge,
    )
    if observed_height_bridges != expected_height_bridges:
        issues.append("R059 Challenge reducer-height boundaries differ from the documented imported-definition boundaries")
    if len(re.findall(r"(?m)^\s*run_cmd\s+do\s*$", challenge)) != 2:
        issues.append("R059 Challenge must contain exactly two documented nonlogical height-boundary commands")
    if not re.search(r"\btheorem\s+RelativeModel\.euclidean_excludes_close_of_newtonian_initial_certificate\b", challenge):
        issues.append("R059 theorem declaration missing from Challenge")
    if re.findall(r"^\s*(?:public\s+)?import\s+(\S+)", solution, re.M) != ["AsteroidPairs.NewtonianGuardedWindow"]:
        issues.append("Solution must import the actual substantive R059 proof module")
    for theorem in expected:
        if not re.search(r"\btheorem\s+(?:[A-Za-z_][A-Za-z0-9_]*\.)*" + re.escape(theorem.rsplit(".", 1)[-1]) + r"\b", challenge):
            issues.append("missing Challenge declaration: " + theorem)
    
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
    
    r059_definitions = [
        ("AsteroidPairs/RelativeDynamics.lean", "abbrev Vec3 := Fin 3 → ℝ"),
        ("AsteroidPairs/RelativeDynamics.lean", "structure RelativeModel where"),
        ("AsteroidPairs/EuclideanGeometry.lean", "abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)"),
        ("AsteroidPairs/EuclideanGeometry.lean", "def toPhysicalVec3 (q : Vec3)"),
        ("AsteroidPairs/NewtonianRegularity.lean", "noncomputable def physicalNewtonianAcceleration"),
        ("AsteroidPairs/CartesianRegularity.lean", "noncomputable def RelativeModel.cartesianNewtonianField"),
    ]
    for file_path, marker in r059_definitions:
        exact = exact_declaration(file_path, marker)
        if exact and exact not in challenge:
            issues.append(f"R059 Challenge definition differs from source: {file_path} / {marker}")
        if exact and challenge.count(exact) != 1:
            issues.append(f"R059 Challenge definition not unique: {file_path} / {marker}")
    
    source = (root / "AsteroidPairs/NewtonianGuardedWindow.lean").read_text(
        encoding="utf-8"
    )
    target = "theorem RelativeModel.euclidean_excludes_close_of_newtonian_initial_certificate"
    i = source.find(target)
    j = source.find(" := by", i) if i >= 0 else -1
    if i < 0 or j < 0 or source[i:j] not in challenge:
        issues.append("R059 Challenge theorem signature differs from substantive source")
elif expected in (["AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_le"], ["AsteroidPairs.physicalNewtonianAcceleration_translated_commonDisplacement_optimal"]):
    # Reconstruct the entire trusted Challenge from the substantive alias,
    # field and theorem signature. Reject any additional commands.
    field_source = (root / "AsteroidPairs/NewtonianRegularity.lean").read_text(encoding="utf-8")
    alias_source = (root / "AsteroidPairs/EuclideanGeometry.lean").read_text(encoding="utf-8")
    proof_source = (root / "AsteroidPairs/NewtonianSecondDerivative.lean").read_text(encoding="utf-8")
    alias = "abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)"
    i = field_source.find("noncomputable def physicalNewtonianAcceleration\n")
    j = field_source.find("\n\n", i) if i >= 0 else -1
    k = proof_source.find("theorem " + expected[0].rsplit(".", 1)[-1] + "\n")
    m = proof_source.find(" := by", k) if k >= 0 else -1
    if alias not in alias_source or min(i, j, k, m) < 0:
        issues.append("Common-displacement definition or signature not found")
    else:
        expected_challenge = ("module\n\npublic import Mathlib\n\npublic section\n\n"
            "namespace AsteroidPairs\n\n" + alias + "\n\n"
            + field_source[i:j] + "\n\n" + proof_source[k:m]
            + " := by\n  sorry\n\nend AsteroidPairs\n")
        # This editorial candidate permits only the exact reviewed docstrings.
        if active.name == "r109-sharp-common-displacement-stability-v2":
            expected_challenge = expected_challenge.replace("abbrev PhysicalVec3", "/-- Real Euclidean three-dimensional space, with the physical Euclidean norm. -/\nabbrev PhysicalVec3", 1)
            expected_challenge = expected_challenge.replace("noncomputable def physicalNewtonianAcceleration", "/-- Exact point-source acceleration at a source-relative position. The theorem\nuses this field only on configurations with positive source clearance. -/\nnoncomputable def physicalNewtonianAcceleration", 1)
            expected_challenge = expected_challenge.replace("theorem physicalNewtonianAcceleration_translated_commonDisplacement_optimal", "/-- The coefficient six bounds the change in differential acceleration under\ncommon displacement, assuming clearance on both pair segments. Every smaller\nreal coefficient fails when the source parameter is positive. -/\ntheorem physicalNewtonianAcceleration_translated_commonDisplacement_optimal", 1)
        if challenge != expected_challenge:
            issues.append("Common-displacement Challenge differs from exact source definitions/signature")
    if solution != "module\n\npublic import AsteroidPairs.NewtonianSecondDerivative\n":
        issues.append("Common-displacement Solution must import only the substantive proof module")
elif expected == ["AsteroidPairs.physicalDifferentialAcceleration_selfSimilar_contraction"]:
    # Reconstruct the complete trust boundary from the actual source.
    # No extra commands, definitions or axioms in the Mathlib-only Challenge.
    alias_source = (root / "AsteroidPairs/EuclideanGeometry.lean").read_text(encoding="utf-8")
    field_source = (root / "AsteroidPairs/NewtonianRegularity.lean").read_text(encoding="utf-8")
    proof_source = (root / "AsteroidPairs/NewtonianMultiscaleBounds.lean").read_text(encoding="utf-8")
    alias = "abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)"
    i = field_source.find("noncomputable def physicalNewtonianAcceleration\n")
    j = field_source.find("\n\n", i) if i >= 0 else -1
    k = proof_source.find("noncomputable def physicalDifferentialAcceleration\n")
    m = proof_source.find("\n\n", k) if k >= 0 else -1
    n = proof_source.find("theorem physicalDifferentialAcceleration_selfSimilar_contraction\n")
    p = proof_source.find(" := by", n) if n >= 0 else -1
    if alias not in alias_source or min(i, j, k, m, n, p) < 0:
        issues.append("Multiscale enclosure source definitions or signature not found")
    else:
        # The second version mirrors the imported Newtonian field height.
        # Only this exact documented nonlogical command is permitted.
        height_bridge = (
            "-- Mirror the imported-definition reducer-height boundary in the substantive\n"
            "-- module. This affects only the height computed for subsequent definitions,\n"
            "-- not the field body, theorem statement or permitted axioms.\n"
            "open Lean in\n"
            "run_cmd do\n"
            "  modifyEnv fun env =>\n"
            "    Lean.setDefHeightOverride env `AsteroidPairs.physicalNewtonianAcceleration 0\n"
            "\n"
        ) if active.name in {"multiscale-differential-acceleration-enclosure-v2", "multiscale-differential-acceleration-enclosure-v3"} else ""
        expected_challenge = (
            "module\n\npublic import Mathlib\n\npublic section\n\n"
            "open scoped InnerProductSpace\n\nnamespace AsteroidPairs\n\n"
            "/-- Physical three-dimensional real Euclidean space. -/\n"
            + alias + "\n\n"
            "/-- Newtonian point-source acceleration at a source-relative position. -/\n"
            + field_source[i:j] + "\n\n"
            + height_bridge +
            "/-- Difference of the two source-induced accelerations under a common\n"
            "displacement. The source is at the coordinate origin. -/\n"
            + proof_source[k:m] + "\n\n"
            "/-- Enclosure of the worst-case differential-acceleration error at every\n"
            "supplied refinement level, with exact width contraction and arbitrary\n"
            "positive tolerance. Angles are in radians. -/\n"
            + proof_source[n:p] + " := by\n  sorry\n\nend AsteroidPairs\n"
        )
        if challenge != expected_challenge:
            issues.append("Multiscale Challenge differs from exact source definitions/signature")
    if solution != "module\n\npublic import AsteroidPairs.NewtonianMultiscaleBounds\n":
        issues.append("Multiscale Solution must import only the substantive proof module")
elif m007:
    # Reconstruct the entire trusted four-statement Challenge. No unchecked
    # field definitions, additional declarations or extra commands are allowed.
    field_source = (root / "AsteroidPairs/NewtonianRegularity.lean").read_text(encoding="utf-8")
    alias_source = (root / "AsteroidPairs/EuclideanGeometry.lean").read_text(encoding="utf-8")
    proof_source = (root / "AsteroidPairs/NewtonianEnclosingBall.lean").read_text(encoding="utf-8")
    alias = "abbrev PhysicalVec3 := EuclideanSpace ℝ (Fin 3)"
    def exact_block(source, marker, stop):
        i = source.find(marker)
        j = source.find(stop, i) if i >= 0 else -1
        if min(i, j) < 0:
            issues.append("M007 exact declaration not found: " + marker)
            return ""
        return source[i:j]
    if alias not in alias_source:
        issues.append("M007 physical vector alias missing")
    field = exact_block(field_source, "noncomputable def physicalNewtonianAcceleration\n", "\n\n")
    definitions = ["newtonianAccelerationBallCenter","newtonianAccelerationBallRadius","newtonianAccelerationErrorBallShift","physicalIndependentDifferentialAccelerationError","newtonianDifferentialErrorUpper","radialContactLower","newtonianDifferentialErrorLower"]
    height_bridge = "-- Mirror the imported-definition reducer-height boundary of the physical field.\n-- This changes only reducer metadata for subsequent definitions.\nopen Lean in\nrun_cmd do\n  modifyEnv fun env =>\n    Lean.setDefHeightOverride env `AsteroidPairs.physicalNewtonianAcceleration 0\n\n"
    expected_challenge = (
        "module\n\npublic import Mathlib\n\npublic section\n\n"
        "open scoped InnerProductSpace\n\nnamespace AsteroidPairs\n\n"
        + alias + "\n\n" + field + "\n\n" + height_bridge
        + "\n\n".join(exact_block(proof_source, "noncomputable def " + n + "\n", "\n\n") for n in definitions)
        + "\n\n" + "\n\n".join(
            exact_block(proof_source, "theorem " + n.rsplit(".", 1)[-1] + "\n", " := by")
            + " := by\n  sorry" for n in expected)
        + "\n\nend AsteroidPairs\n"
    )
    if challenge != expected_challenge:
        issues.append("M007 Challenge differs from exact reviewed definitions and four signatures")
    if solution != "module\n\npublic import AsteroidPairs.NewtonianEnclosingBall\n":
        issues.append("M007 Solution must import only the substantive proof module")
    if [r.get("declaration") for r in meta.get("status", {}).get("main_results", [])] != expected:
        issues.append("M007 metadata main_results must match all four selected declarations")
else:
    issues.append("New active theorem requires a reviewed statement-specific Challenge/Solution validation profile")

modules = sorted((root / "AsteroidPairs").rglob("*.lean"))
imports = re.findall(r"^(?:public\s+)?import\s+(AsteroidPairs\.\S+)", (root / "AsteroidPairs.lean").read_text(), re.M)
expectedImports = ["AsteroidPairs." + str(p.relative_to(root / "AsteroidPairs").with_suffix("")).replace("/", ".") for p in modules]
if sorted(imports) != sorted(expectedImports):
    issues.append("root module does not import EVERY substantive Lean source")
if issues:
    print("\n".join(issues), file=sys.stderr)
    sys.exit(1)
print(f"Metadata and complete source coverage validated ({len(modules)} substantive modules).")
