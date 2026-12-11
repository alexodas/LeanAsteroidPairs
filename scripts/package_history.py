"""Immutable candidate-package snapshots and active-package discovery."""
from pathlib import Path, PurePosixPath
import json
import re
import subprocess
import tomllib

REQUIRED = ("Challenge.lean", "Solution.lean", "comparator.json", "formalization.yaml")

# Explicitly reviewed four-declaration M007 draft selection; other candidates
# keep their existing exact statement-specific profiles.
M007_PACKAGE = "newtonian-enclosing-balls-and-differential-maxima-v3"
M007_SELECTION = [
    "AsteroidPairs.physicalNewtonianAccelerationBall_sharp",
    "AsteroidPairs.physicalNewtonianAccelerationBall_contact_iff",
    "AsteroidPairs.physicalIndependentDifferentialAccelerationError_max_classification",
    "AsteroidPairs.physicalIndependentDifferentialAccelerationError_fourContact_enclosure"
]


# Explicit project-lead authorization: this exact unpublished draft was
# superseded by a description-only revision. Keep its Git history, not a
# redundant working-tree package. No other package is exempted.
APPROVED_DRAFT_RETIREMENTS = {
    "r059-newtonian-exclusion": {
        "Challenge.lean": ("100644", "blob", "2940bfef545e7d7280619ab1e6373457b7e55d5c"),
        "Solution.lean": ("100644", "blob", "e9bbd6bd06e2ec9ca2fedcc62ad0ad2fbbfeface"),
        "comparator.json": ("100644", "blob", "a1cd36b0cb532c014458bbda6b2e92361d354e2e"),
        "formalization.yaml": ("100644", "blob", "5ffbbe47a7c46c934e552536d86cdc81bb3527eb"),
    },
}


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


def authorized_draft_retirements(previous, current, approvals=APPROVED_DRAFT_RETIREMENTS):
    """Permit only complete removal of an explicitly approved exact draft."""
    retired = set()
    for name, files in approvals.items():
        prefix = f"palomar/{name}/"
        expected = {prefix + filename: entry for filename, entry in files.items()}
        actual = {path: entry for path, entry in previous.items() if path.startswith(prefix)}
        if actual == expected and not any(path.startswith(prefix) for path in current):
            retired.add(name)
    return retired


def archive_issues(previous, current):
    issues = []
    retired = authorized_draft_retirements(previous, current)
    previous_names = {package_name(path) for path in previous}
    for path, entry in sorted(previous.items()):
        if package_name(path) not in retired and current.get(path) != entry:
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


def active_package_path(lakefile_text):
    """The two Lake source directories are the single active-candidate selector."""
    data = tomllib.loads(lakefile_text)
    if data.get("srcDir", ".") not in (".", ""):
        raise ValueError("The package-level Lake source directory must remain the project root")
    paths = []
    for module in ("Challenge", "Solution"):
        libraries = [lib for lib in data.get("lean_lib", []) if lib.get("name") == module]
        if len(libraries) != 1 or libraries[0].get("roots") != [module]:
            raise ValueError(f"Expected one Lake library rooted at {module}")
        path = libraries[0].get("srcDir", "")
        if not isinstance(path, str) or not re.fullmatch(r"palomar/[A-Za-z0-9][A-Za-z0-9_-]*", path):
            raise ValueError(f"{module} must use a named palomar/ candidate source directory")
        paths.append(path)
    if paths[0] != paths[1]:
        raise ValueError("Challenge and Solution must use the same active candidate directory")
    return paths[0]


def active_package_dir(root, entries=None):
    """Resolve and validate the sole authoritative candidate without root copies."""
    path = active_package_path((root / "lakefile.toml").read_text(encoding="utf-8"))
    candidate = root / path
    if candidate.is_symlink() or not candidate.is_dir():
        raise ValueError(f"Missing or nonregular active candidate: {path}")
    for file in REQUIRED:
        duplicate = root / file
        if duplicate.exists() or duplicate.is_symlink():
            raise ValueError(f"Duplicate root Palomar artifact is forbidden: {file}")
        artifact = candidate / file
        if artifact.is_symlink() or not artifact.is_file():
            raise ValueError(f"Missing or nonregular active artifact: {path}/{file}")
        if entries is not None and f"{path}/{file}" not in entries:
            raise ValueError(f"Active artifact must be tracked: {path}/{file}")
    return candidate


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


if __name__ == "__main__":
    root = Path(__file__).resolve().parent.parent
    print(active_package_dir(root, current_package_entries(root)).relative_to(root).as_posix())
