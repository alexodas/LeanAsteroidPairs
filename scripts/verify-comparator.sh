#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for cmd in bwrap lake lean python3; do
  command -v "$cmd" >/dev/null || { echo "missing $cmd" >&2; exit 1; }
done
prefix=$(lean --print-prefix)
for tool in lake leanexport leanchecker nanoda_bin con-ron; do
  test -x "$prefix/bin/$tool" || { echo "missing $prefix/bin/$tool" >&2; exit 1; }
done
tmp=$(mktemp "${TMPDIR:-/tmp}/asteroid-comparator.XXXXXX")
trap 'rm -f "$tmp"' EXIT
active=$(python3 scripts/package_history.py)
python3 - "$active/comparator.json" "$tmp" "$prefix" <<'PY'
import json
import pathlib
import sys
src, dst, prefix = sys.argv[1:]
config = json.loads(pathlib.Path(src).read_text(encoding="utf-8"))
if "external_kernels" in config:
    raise SystemExit("external_kernels must not be present in comparator.json")
config.pop("enable_nanoda", None)
config["external_kernels"] = {
    "nanoda": [f"{prefix}/bin/nanoda_bin"],
    "con-ron": [f"{prefix}/bin/con-ron"],
}
pathlib.Path(dst).write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")
PY
# Comparator compares exported kernel declarations, not only textual
# source. If a declaration differs, show its *actual* type and body on
# each side so we can repair instance elaboration without declaring a
# mathematically relevant definition to be an unchecked hole.
if lake comparator --config "$tmp"; then
  exit 0
else
  comparator_status=$?
fi

echo "Comparator failed (exit ${comparator_status}). Inspecting the exact" >&2
echo "exported selected theorems and all candidate field/enclosure definitions on each side:" >&2
debug_file=$(mktemp "${TMPDIR:-/tmp}/asteroid-const-debug.XXXXXX.lean")
trap 'rm -f "$tmp" "$debug_file"' EXIT
for module in Challenge Solution; do
  echo "------ ${module} ------" >&2
  # The module name is the *only* shell-expanded input. The Lean script
  # must be literal: a backtick in Lean name syntax is not shell syntax.
  printf 'import %s\n' "$module" > "$debug_file"
  printf 'set_option pp.all true\n' >> "$debug_file"
  while IFS= read -r selected; do
    printf '#print %s\n' "$selected" >> "$debug_file"
  done < <(python3 -c 'import json,sys; print(*json.load(open(sys.argv[1]))["theorem_names"], sep=chr(10))' "$active/comparator.json")
  cat >> "$debug_file" <<'LEAN'
open Lean Elab Command
run_cmd do
  let env ← getEnv
  let candidates : List Lean.Name := [
    `AsteroidPairs.physicalNewtonianAcceleration,
    `AsteroidPairs.physicalDifferentialAcceleration,
    `AsteroidPairs.newtonianAccelerationBallCenter,
    `AsteroidPairs.newtonianAccelerationBallRadius,
    `AsteroidPairs.newtonianAccelerationErrorBallShift,
    `AsteroidPairs.physicalIndependentDifferentialAccelerationError,
    `AsteroidPairs.newtonianDifferentialErrorUpper,
    `AsteroidPairs.radialContactLower,
    `AsteroidPairs.newtonianDifferentialErrorLower
  ]
  let targets := candidates.filter (fun n => (env.find? n).isSome)
  for target in targets do
    match env.find? target with
    | some (.defnInfo info) =>
      let hintsText := match info.hints with
        | .opaque => "opaque"
        | .abbrev => "abbrev"
        | .regular h => s!"regular height={h}"
      let safetyText := match info.safety with
        | .safe => "safe"
        | .unsafe => "unsafe"
        | .partial => "partial"
      logInfo m!"Comparator DEBUG {target}: {hintsText}, {safetyText}, universes={repr info.levelParams}"
      logInfo m!"Comparator DEBUG {target} TYPE: {info.type}"
      logInfo m!"Comparator DEBUG {target} BODY: {info.value}"
      logInfo m!"Comparator DEBUG {target} TYPE HASH: {hash info.type}"
      logInfo m!"Comparator DEBUG {target} BODY HASH: {hash info.value}"
      logInfo m!"Comparator DEBUG {target} ALL: {repr info.all}"
    | some _ => logInfo m!"R059 DEBUG {target}: not a definition"
    | none => throwError "R059 debug: declaration unavailable: {target}"
LEAN
  lake env lean "$debug_file" || true
done
exit "$comparator_status"
