"""Immutable candidate-package snapshots and active-package discovery."""
from pathlib import Path, PurePosixPath
import json
import subprocess

REQUIRED = ("Challenge.lean", "Solution.lean", "comparator.json", "formalization.yaml")


def git(root, *args):
    return subprocess.check_output(["git", *args], cwd=root)


def package_name(path):
    parts = PurePosixPath(path).parts
    return parts[1] if len(parts) >= 3 and parts[0] == "palomar" else None


def previous_package_entries(root):
    # On a PR merge ref HEAD^1 is the accepted base; otherwise the first parent.
    raw = git(root, "ls-tree", "-r", "-z", "HEAD^1", "--", "palomar/")
    entries = {}
    for item in raw.split(b"\0"):
        if item:
            info, path = item.split(b"\t", 1)
            mode, kind, oid = info.decode("ascii").split()
            entries[path.decode("utf-8")] = (mode, kind, oid)
    return entries


def current_package_entries(root):
    raw = git(root, "ls-files", "-s", "-z", "--", "palomar/")
    entries = {}
    for item in raw.split(b"\0"):
        if item:
            info, path = item.split(b"\t", 1)
            mode, oid, stage = info.decode("ascii").split()
            name = path.decode("utf-8")
            file = root / name
            if stage != "0" or mode not in ("100644", "100755") or file.is_symlink() or not file.is_file():
                raise ValueError(f"Candidate archive must contain tracked regular files: {name}")
            actual_oid = git(root, "hash-object", "--no-filters", "--", name).decode("ascii").strip()
            if actual_oid != oid:
                raise ValueError(f"Candidate archive working file differs from tracked contents: {name}")
            entries[name] = (mode, "blob", oid)
    # Detect untracked additions as well as tracked ones (including ignored files).
    archive = root / "palomar"
    if archive.is_symlink() or not archive.is_dir():
        raise ValueError("Missing or nonregular candidate archive directory")
    for p in archive.rglob("*"):
        if p.is_symlink() or (not p.is_dir() and p.relative_to(root).as_posix() not in entries):
            raise ValueError(f"Untracked or nonregular candidate artifact: {p.relative_to(root)}")
    return entries


def archive_issues(previous, current):
    issues = []
    previous_names = {package_name(path) for path in previous}
    for path, entry in sorted(previous.items()):
        if current.get(path) != entry:
            issues.append(f"Historical candidate artifact removed or modified: {path}")
    for path in sorted(current.keys() - previous.keys()):
        if package_name(path) in previous_names:
            issues.append(f"Historical candidate package must not gain files: {path}")
    return issues


def package_layout_issues(entries):
    issues = []
    names = {package_name(path) for path in entries}
    if not names or None in names:
        issues.append("Every candidate artifact must be inside a named palomar/ directory")
    for name in sorted(n for n in names if n is not None):
        for file in REQUIRED:
            path = f"palomar/{name}/{file}"
            if path not in entries:
                issues.append(f"Incomplete candidate package: {path}")
    return issues


def active_package_matches(root, entries):
    names = {package_name(path) for path in entries}
    return sorted(
        name for name in names if name is not None and
        all(f"palomar/{name}/{file}" in entries and
            (root / file).is_file() and not (root / file).is_symlink() and
            (root / "palomar" / name / file).read_bytes() == (root / file).read_bytes()
            for file in REQUIRED)
    )


def candidate_metadata_issues(root, entries):
    issues = []
    for name in sorted(n for n in {package_name(p) for p in entries} if n is not None):
        base = root / "palomar" / name
        if not all((base / f).is_file() for f in REQUIRED):
            continue
        try:
            config = json.loads((base / "comparator.json").read_text(encoding="utf-8"))
            meta = json.loads((base / "formalization.yaml").read_text(encoding="utf-8"))
            if not config.get("theorem_names") or config["theorem_names"] != [
                row.get("lean") for row in meta.get("alignment", {}).get("statements", [])
            ]:
                issues.append(f"Candidate metadata / Comparator selection mismatch: {name}")
        except (OSError, ValueError, TypeError, KeyError) as exc:
            issues.append(f"Cannot read candidate metadata: {name}: {exc}")
    return issues
