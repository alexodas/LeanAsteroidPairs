#!/usr/bin/env python3
"""Regression tests for the actual documentation history checks."""
from pathlib import Path
import re
import unittest

from package_history import active_package_dir
from documentation_history import (
    result_rows, mapping_issues, comparator_checked_ids,
    historical_run_links, verification_issues, main_result_rows, main_result_issues,
)

ROOT = Path(__file__).resolve().parent.parent


class DocumentationHistoryTests(unittest.TestCase):
    def setUp(self):
        self.document = (ROOT / "docs/main-result-details.md").read_text(encoding="utf-8")
        self.verification = (ROOT / "docs/building-and-verification.md").read_text(encoding="utf-8")
        errors = []
        self.rows = result_rows(self.document, errors)
        self.checked = comparator_checked_ids(self.verification, errors)
        self.links = historical_run_links(self.verification)
        self.assertFalse(errors, errors)
        self.assertTrue(self.rows and self.checked and self.links)
        self.ids = {r["id"] for r in self.rows}
        self.first = self.rows[0]
        self.entry = re.search(
            r"(?m)^<!-- RESULT:" + self.first["id"] + r" -->\n- .+$",
            self.document,
        ).group(0)

    def test_unchanged_passes(self):
        self.assertFalse(mapping_issues(self.rows, self.rows))
        self.assertFalse(verification_issues(self.checked, self.checked, self.ids, self.links, self.links))

    def test_deleted_result_rejected(self):
        errors = []
        modified = result_rows(self.document.replace(self.entry, "", 1), errors)
        self.assertFalse(errors, errors)
        self.assertTrue(any(self.first["id"] in e for e in mapping_issues(self.rows, modified)))

    def test_changed_theorem_rejected(self):
        errors = []
        changed = self.entry.replace(self.first["lean"], self.first["lean"] + "_changed")
        modified = result_rows(self.document.replace(self.entry, changed, 1), errors)
        self.assertFalse(errors, errors)
        self.assertTrue(mapping_issues(self.rows, modified))

    def test_changed_source_rejected(self):
        errors = []
        changed = self.entry.replace(self.first["file"], "AsteroidPairs/Other.lean")
        modified = result_rows(self.document.replace(self.entry, changed, 1), errors)
        self.assertFalse(errors, errors)
        self.assertTrue(mapping_issues(self.rows, modified))

    def test_duplicate_result_rejected(self):
        errors = []
        result_rows(self.document + "\n" + self.entry + "\n", errors)
        self.assertTrue(errors)

    def test_malformed_result_id_rejected_even_when_other_rows_are_valid(self):
        errors = []
        malformed = self.entry.replace(self.first["id"], "R60")
        result_rows(self.document + "\n" + malformed + "\n", errors)
        self.assertTrue(any("Malformed scientific result marker" in e for e in errors))

    def test_malformed_marker_syntax_rejected(self):
        errors = []
        malformed = self.entry.replace("<!-- RESULT:", "<!-- RESULT:bad", 1)
        result_rows(self.document + "\n" + malformed + "\n", errors)
        self.assertTrue(errors)

    def test_missing_reference_rejected(self):
        errors = []
        result_rows(self.document.replace(self.entry, self.entry.splitlines()[0], 1), errors)
        self.assertTrue(errors)

    def test_removed_individual_comparator_status_rejected(self):
        removed = sorted(self.checked)[0]
        self.assertTrue(any(removed in e for e in verification_issues(
            self.checked, self.checked - {removed}, self.ids, self.links, self.links)))

    def test_unknown_comparator_status_rejected(self):
        unknown = "R" + str(max(int(r[1:]) for r in self.ids) + 1).zfill(3)
        self.assertTrue(any(unknown in e for e in verification_issues(
            self.checked, self.checked | {unknown}, self.ids, self.links, self.links)))

    def test_missing_comparator_record_rejected(self):
        errors = []
        comparator_checked_ids(self.verification.replace(
            "**Individually Comparator-checked results (cumulative):**", "**Removed:**"), errors)
        self.assertTrue(errors)

    def test_removed_run_link_rejected(self):
        removed = sorted(self.links)[0]
        modified = historical_run_links(self.verification.replace(removed, ""))
        self.assertTrue(any(removed in e for e in verification_issues(
            self.checked, self.checked, self.ids, self.links, modified)))

    def test_reordering_and_new_results_allowed(self):
        self.assertFalse(mapping_issues(self.rows, list(reversed(self.rows))))



class MainResultTests(unittest.TestCase):
    def setUp(self):
        import json
        self.readme = (ROOT / "README.md").read_text(encoding="utf-8")
        self.meta = json.loads((ROOT / "palomar/r109-sharp-common-displacement-stability-v2/formalization.yaml").read_text(encoding="utf-8"))
        self.selected = [r["lean"] for r in self.meta["alignment"]["statements"]]
        self.description = self.meta["project"]["description"]
        errors = []
        self.rows = main_result_rows(self.readme, errors)
        self.names = {r["lean"] for r in result_rows(
            (ROOT / "docs/main-result-details.md").read_text(encoding="utf-8"), errors)}
        self.assertFalse(errors, errors)
        self.assertEqual(self.rows[self.selected[0]]["description"], self.description.strip())

    def with_second(self):
        # Synthetic documentation only; never presented as a proved main result.
        name = next(n for n in sorted(self.names) if n not in self.rows)
        number = max(int(r["number"]) for r in self.rows.values()) + 1
        block = (
            f"#### 1.1.{number}. Synthetic second principal result\n\n"
            f"<!-- MAIN_RESULT_DESCRIPTION_BEGIN:{name} -->\n"
            "Synthetic description for regression testing only.\n"
            f"<!-- MAIN_RESULT_DESCRIPTION_END:{name} -->\n\n"
        )
        modified = self.readme.replace("## 7. References", block + "## 7. References", 1)
        errors = []
        rows = main_result_rows(modified, errors)
        self.assertFalse(errors, errors)
        return name, rows

    def test_multiple_main_results_allowed(self):
        name, rows = self.with_second()
        self.assertIn(name, rows)
        self.assertFalse(main_result_issues(self.rows, rows, self.selected, self.description, self.names))

    def test_selection_can_change_without_losing_previous_results(self):
        name, rows = self.with_second()
        self.assertFalse(main_result_issues(self.rows, rows, [name], rows[name]["description"], self.names))

    def test_previous_main_result_cannot_disappear(self):
        name, rows = self.with_second()
        current = {name: rows[name]}
        self.assertTrue(main_result_issues(self.rows, current, [name], rows[name]["description"], self.names))

    def test_preserved_description_cannot_be_overwritten(self):
        name = self.selected[0]
        changed = {**self.rows, name: {**self.rows[name], "description": "Replaced"}}
        self.assertTrue(main_result_issues(self.rows, changed, [name], "Replaced", self.names))

    def test_selected_description_revision_with_archive_allowed(self):
        name = self.selected[0]
        changed = {**self.rows, name: {**self.rows[name], "description": "Revised"}}
        archive = {(name, self.rows[name]["description"])}
        self.assertFalse(main_result_issues(self.rows, changed, [name], "Revised", self.names, archive))

    def test_description_revision_with_wrong_archive_rejected(self):
        name = self.selected[0]
        changed = {**self.rows, name: {**self.rows[name], "description": "Revised"}}
        archive = {(name, "Different historical account")}
        self.assertTrue(main_result_issues(self.rows, changed, [name], "Revised", self.names, archive))

    def test_archived_description_does_not_allow_renumbering(self):
        name = self.selected[0]
        changed = {**self.rows, name: {**self.rows[name], "number": "999", "description": "Revised"}}
        archive = {(name, self.rows[name]["description"])}
        self.assertTrue(main_result_issues(self.rows, changed, [name], "Revised", self.names, archive))

    def test_unselected_description_revision_rejected_even_with_archive(self):
        name, rows = self.with_second()
        changed = {**rows, name: {**rows[name], "description": "Revised"}}
        archive = {(name, rows[name]["description"])}
        self.assertTrue(main_result_issues(rows, changed, self.selected, self.description, self.names, archive))

    def test_selected_description_must_match(self):
        name, rows = self.with_second()
        self.assertTrue(main_result_issues(self.rows, rows, [name], self.description, self.names))

    def test_intermediate_selection_before_consolidation(self):
        name = "AsteroidPairs.IntermediateTest"
        description = "Intermediate candidate description."
        self.assertFalse(main_result_issues(self.rows, self.rows, [name], description,
            self.names, intermediate_descriptions={name: description}))
        self.assertTrue(main_result_issues(self.rows, self.rows, [name], description, self.names))
        self.assertTrue(main_result_issues(self.rows, self.rows, [name], "Wrong", self.names,
            intermediate_descriptions={name: description}))
        self.assertTrue(main_result_issues(self.rows, {}, [name], description, self.names,
            intermediate_descriptions={name: description}))
        # An intermediate description cannot override a consolidated one.
        self.assertTrue(main_result_issues(self.rows, self.rows, self.selected, "Wrong",
            self.names, intermediate_descriptions={self.selected[0]: "Wrong"}))

    def test_reviewed_intermediate_group_requires_exact_coverage(self):
        names = ["AsteroidPairs.TestA", "AsteroidPairs.TestB"]
        desc = "Joint scientific account."
        mapping = {n: desc for n in names}
        self.assertFalse(main_result_issues(self.rows, self.rows, names, desc, self.names,
            intermediate_descriptions=mapping, reviewed_multi_selection=names))
        self.assertTrue(main_result_issues(self.rows, self.rows, names, desc, self.names,
            intermediate_descriptions=mapping))
        self.assertTrue(main_result_issues(self.rows, self.rows, list(reversed(names)), desc, self.names,
            intermediate_descriptions=mapping, reviewed_multi_selection=names))
        self.assertTrue(main_result_issues(self.rows, self.rows, names, desc, self.names,
            intermediate_descriptions={names[0]: desc}, reviewed_multi_selection=names))

    def test_reviewed_consolidated_group_requires_matching_members_and_description(self):
        names = ["AsteroidPairs.TestA", "AsteroidPairs.TestB"]
        desc = "Joint scientific account."
        number = max(int(r["number"]) for r in self.rows.values()) + 1
        doc = self.readme.replace("## 7. References",
            f"#### 1.1.{number}. Synthetic principal group\n\n"
            f"<!-- MAIN_RESULT_GROUP:{','.join(names)} -->\n"
            f"<!-- MAIN_RESULT_DESCRIPTION_BEGIN:{names[0]} -->\n{desc}\n"
            f"<!-- MAIN_RESULT_DESCRIPTION_END:{names[0]} -->\n\n## 7. References", 1)
        errors = []
        rows = main_result_rows(doc, errors)
        self.assertFalse(errors, errors)
        self.assertEqual(rows[names[0]]["members"], names)
        science = self.names | set(names)
        self.assertFalse(main_result_issues(self.rows, rows, names, desc, science,
            reviewed_multi_selection=names))
        self.assertTrue(main_result_issues(self.rows, rows, names, "Wrong", science,
            reviewed_multi_selection=names))
        self.assertTrue(main_result_issues(self.rows, rows, names, desc, science - {names[1]},
            reviewed_multi_selection=names))
        changed = {**rows, names[0]: {**rows[names[0]], "members": [names[0]]}}
        self.assertTrue(main_result_issues(rows, changed, names, desc, science,
            reviewed_multi_selection=names))

    def test_mismatched_marker_rejected(self):
        name = self.selected[0]
        errors = []
        main_result_rows(self.readme.replace(
            f"<!-- MAIN_RESULT_DESCRIPTION_END:{name} -->",
            "<!-- MAIN_RESULT_DESCRIPTION_END:Wrong.Theorem -->", 1), errors)
        self.assertTrue(errors)

    def test_legacy_single_result_migration(self):
        name = self.selected[0]
        old = (
            "<!-- MAIN_RESULT_DESCRIPTION_BEGIN -->\n"
            + self.description + "\n<!-- MAIN_RESULT_DESCRIPTION_END -->"
        )
        errors = []
        rows = main_result_rows(old, errors, name)
        self.assertFalse(errors, errors)
        # This migration is specific to the first, previously unnumbered result.
        self.assertEqual(rows[name]["number"], "1")
        self.assertEqual(rows[name]["description"], self.description.strip())


if __name__ == "__main__":
    unittest.main()
