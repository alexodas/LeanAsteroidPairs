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
lake comparator --config "$tmp"
