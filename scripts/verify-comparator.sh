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
python3 - comparator.json "$tmp" "$prefix" <<'PY'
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
echo "exported Newtonian finite-source definition on each side:" >&2
debug_file=$(mktemp "${TMPDIR:-/tmp}/asteroid-const-debug.XXXXXX.lean")
trap 'rm -f "$tmp" "$debug_file"' EXIT
for module in Challenge Solution; do
  echo "------ ${module} ------" >&2
  cat > "$debug_file" <<EOF
import ${module}
open Lean Elab Command
run_cmd do
  let some (.defnInfo info) :=
      (← getEnv).find? `AsteroidPairs.NewtonianPointSource.finiteDifferentialAcceleration
    | throwError "Newtonian finite-source def not found"
  logInfo m!"R053 DEBUG TYPE: {repr info.type}"
  logInfo m!"R053 DEBUG BODY: {repr info.value}"
EOF
  lake env lean "$debug_file" || true
done
exit "$comparator_status"
