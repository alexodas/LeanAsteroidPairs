"""Parse canonical documentation and check preservation of research history.

No duplicate registry: callers supply the current and previous Markdown, or
the former ledger read from Git history during the one-time migration.
"""
import re


def result_rows(document, issues):
    markers = re.findall(r"(?m)^<!-- RESULT:(R\d{3,}) -->\s*$", document)
    pattern = r"(?m)^<!-- RESULT:(R\d{3,}) -->[ \t]*\n- \*\*(R\d{3,}) — [^\n]+?:\*\* \x60([A-Za-z0-9_.]+)\x60 · \[source\]\(\.\./(AsteroidPairs/[A-Za-z0-9_/]+\.lean)\)\.[ \t]*$"
    rows = []
    for identifier, label, lean, file in re.findall(pattern, document):
        if identifier != label:
            issues.append(f"{identifier}: displayed result ID differs from marker")
        rows.append({"id": identifier, "lean": lean, "file": file,
                     "module": file.removesuffix(".lean").replace("/", ".")})
    ids = [row["id"] for row in rows]
    if markers != ids or len(ids) != len(set(ids)) or not ids:
        issues.append("Scientific result markers must be unique and each have one exact theorem/source reference")
    if len({r["lean"] for r in rows}) != len(rows):
        issues.append("Duplicate indexed Lean theorem")
    return rows


def mapping_issues(previous, current):
    mapping = {row["id"]: (row["lean"], row["file"]) for row in current}
    return [
        f"Result {old['id']}: previous theorem/file mapping removed or changed"
        for old in previous
        if mapping.get(old["id"]) != (old["lean"], old["file"])
    ]


def comparator_checked_ids(document, issues):
    label = "**Individually Comparator-checked results (cumulative):**"
    records = re.findall(r"(?m)^" + re.escape(label) + r" (R\d{3,}(?:, R\d{3,})*)\.[ \t]*$", document)
    if len(records) != 1 or document.count(label) != 1:
        issues.append("Chapter 4 must contain one well-formed cumulative individual Comparator record")
        return set()
    ids = records[0].split(", ")
    if len(ids) != len(set(ids)):
        issues.append("Duplicate ID in cumulative individual Comparator record")
    return set(ids)


def historical_run_links(document):
    return set(re.findall(r"https://github\.com/alexodas/LeanAsteroidPairs/actions/runs/\d+\b", document))


def verification_issues(previous_checked, current_checked, result_ids,
                        previous_links, current_links):
    issues = []
    for identifier in sorted(previous_checked - current_checked):
        issues.append(f"Historical individual Comparator verification removed: {identifier}")
    for identifier in sorted(current_checked - result_ids):
        issues.append(f"Comparator verification refers to unknown scientific result: {identifier}")
    for link in sorted(previous_links - current_links):
        issues.append(f"Historical Actions run link removed: {link}")
    return issues
