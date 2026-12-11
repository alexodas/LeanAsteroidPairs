"""Parse canonical documentation and check preservation of research history.

No duplicate registry: callers supply the current and previous Markdown, or
the former ledger read from Git history during the one-time migration.
"""
import re


def result_rows(document, issues):
    markers = re.findall(r"(?m)^<!-- RESULT:(R\d{3,}) -->\s*$", document)
    # Count every marker, including malformed ones that the strict row parser
    # cannot recognize. A malformed marker must never silently disappear.
    if len(re.findall(r"<!--\s*RESULT:", document)) != len(markers):
        issues.append("Malformed scientific result marker (expected R followed by at least three digits)")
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


def main_result_rows(document, issues, legacy_name=None):
    """Read the permanent principal result descriptions by exact Lean name.

    The legacy form is accepted only when reading a pre-migration parent.
    """
    begin = r"(?m)^<!-- MAIN_RESULT_DESCRIPTION_BEGIN:([A-Za-z0-9_.]+) -->[ \t]*$"
    end = r"(?m)^<!-- MAIN_RESULT_DESCRIPTION_END:([A-Za-z0-9_.]+) -->[ \t]*$"
    if legacy_name and "<!-- MAIN_RESULT_DESCRIPTION_BEGIN -->" in document:
        if document.count("<!-- MAIN_RESULT_DESCRIPTION_BEGIN -->") != 1 or document.count("<!-- MAIN_RESULT_DESCRIPTION_END -->") != 1:
            issues.append("Invalid legacy principal result description")
            return {}
        description = document.split("<!-- MAIN_RESULT_DESCRIPTION_BEGIN -->", 1)[1].split("<!-- MAIN_RESULT_DESCRIPTION_END -->", 1)[0].strip()
        return {legacy_name: {"number": "1", "description": description}}
    section = re.search(r"(?ms)^### 1\.1\. Main scientific results[ \t]*\n(.*?)(?=^#{1,3} |\Z)", document)
    # Match the section through the next level 1–3 heading or end of file.
    if not section:
        issues.append("Missing cumulative main scientific results section")
        return {}
    content = section.group(1)
    headings = list(re.finditer(r"(?m)^#### 1\.1\.(\d+)\. (.+)$", content))
    rows = {}
    numbers = set()
    for i, heading in enumerate(headings):
        number, title = heading.groups()
        subsection = content[heading.end():headings[i + 1].start() if i + 1 < len(headings) else len(content)]
        starts, ends = list(re.finditer(begin, subsection)), list(re.finditer(end, subsection))
        if len(starts) != 1 or len(ends) != 1 or starts[0].group(1) != ends[0].group(1) or starts[0].end() >= ends[0].start():
            issues.append(f"Main result 1.1.{number}: expected one matching theorem-keyed description")
            continue
        name = starts[0].group(1)
        description = subsection[starts[0].end():ends[0].start()].strip()
        if not description or name in rows or number in numbers:
            issues.append(f"Empty or duplicate main result: {name} / 1.1.{number}")
            continue
        numbers.add(number)
        # A coherent multi-statement principal result has one permanent
        # subsection and one exact joint scientific description. The member
        # declaration list must be explicit, unique and anchored by its first.
        groups = re.findall(r"(?m)^<!-- MAIN_RESULT_GROUP:([A-Za-z0-9_.,]+) -->[ \\t]*$", subsection)
        members = groups[0].split(",") if len(groups) == 1 else [name]
        if (len(groups) > 1 or (groups and (len(members) < 2 or members[0] != name
                or len(set(members)) != len(members)
                or any(not re.fullmatch(r"[A-Za-z0-9_.]+", member) for member in members)))):
            issues.append("Invalid principal-result declaration group: " + name)
        rows[name] = {"number": number, "title": title, "description": description}
        if groups:
            rows[name]["members"] = members
    if not rows or len(list(re.finditer(begin, document))) != len(rows) or len(list(re.finditer(end, document))) != len(rows) or len(headings) != len(rows):
        issues.append("Each principal result needs its own numbered subsection and exactly one matching description pair")
    return rows


def main_result_issues(previous, current, selected, description, scientific_names,
                       archived_descriptions=(), intermediate_descriptions=None, reviewed_multi_selection=()):
    issues = []
    for name, old in previous.items():
        new = current.get(name)
        if new is None:
            issues.append(f"Previous principal result removed: {name}")
        elif new.get("number") != old.get("number"):
            issues.append(f"Previous principal result number changed: {name}")
        elif new.get("members", [name]) != old.get("members", [name]):
            issues.append(f"Previous principal result declaration group changed: {name}")
        elif new.get("description") != old.get("description"):
            # A selected candidate may receive an editorial revision, but its
            # exact former account must be preserved in a pre-existing archive.
            if name not in selected or (name, old["description"]) not in archived_descriptions:
                issues.append(f"Previous principal result description changed without preserved candidate: {name}")
    members_seen = set()
    for name, row in current.items():
        members = row.get("members", [name])
        for member in members:
            if member in members_seen:
                issues.append("Duplicate principal result declaration: " + member)
            members_seen.add(member)
            if member not in scientific_names:
                issues.append(f"Principal result missing from scientific theorem references: {member}")
    # Independent comparison may precede scientific promotion. Only an explicitly
    # validated Chapter 2 candidate can stand in for the selected description;
    # all established principal results still obey the same preservation checks.
    if len(selected) != 1:
        if len(selected) < 2 or list(selected) != list(reviewed_multi_selection) or len(set(selected)) != len(selected):
            issues.append("Comparator multi-selection must be the exact reviewed group")
        elif selected[0] in current:
            row = current[selected[0]]
            if (row.get("members") != list(selected)
                    or row["description"] != description.strip()
                    or any(name in current for name in selected[1:])
                    or any(name not in scientific_names for name in selected)):
                issues.append("Selected principal declaration group and formalization description or source mapping differ")
        elif (any(name in members_seen or (intermediate_descriptions or {}).get(name) != description.strip()
                  for name in selected)):
            issues.append("Comparator must select an exact reviewed intermediate group with matching description")
    elif selected[0] in current:
        if current[selected[0]]["description"] != description.strip():
            issues.append("Selected principal result and formalization.yaml project.description differ")
    elif selected[0] not in (intermediate_descriptions or {}):
        issues.append("Selected Comparator theorem must identify a principal or explicitly validated intermediate result")
    elif intermediate_descriptions[selected[0]] != description.strip():
        issues.append("Selected intermediate result and formalization.yaml project.description differ")
    return issues
