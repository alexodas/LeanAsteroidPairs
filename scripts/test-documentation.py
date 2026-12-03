#!/usr/bin/env python3
"""Regression tests for the actual documentation history checks."""
from pathlib import Path
import re
import unittest

from documentation_history import (
    result_rows, mapping_issues, comparator_checked_ids,
    historical_run_links, verification_issues,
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


if __name__ == "__main__":
    unittest.main()
