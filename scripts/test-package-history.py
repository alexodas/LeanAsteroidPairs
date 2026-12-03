#!/usr/bin/env python3
"""Regression tests for candidate package preservation and selection."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from package_history import (
    REQUIRED, archive_issues, package_layout_issues, active_package_dir, active_package_path,
    APPROVED_DRAFT_RETIREMENTS, authorized_draft_retirements,
)


class PackageHistoryTests(unittest.TestCase):
    def setUp(self):
        self.temp = TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.entries = {}

    def add_package(self, name, version):
        for filename in REQUIRED:
            path = f"palomar/{name}/{filename}"
            p = self.root / path
            p.parent.mkdir(parents=True, exist_ok=True)
            data = f"{version}:{filename}"
            p.write_text(data, encoding="utf-8")
            self.entries[path] = ("100644", "blob", data)

    def select(self, name, solution_name=None):
        path = f"palomar/{name}"
        solution_path = f"palomar/{solution_name or name}"
        (self.root / "lakefile.toml").write_text(
            '[[lean_lib]]\nname = "Challenge"\nroots = ["Challenge"]\n'
            f'srcDir = "{path}"\n'
            '[[lean_lib]]\nname = "Solution"\nroots = ["Solution"]\n'
            f'srcDir = "{solution_path}"\n', encoding="utf-8")

    def selected(self):
        return active_package_dir(self.root, self.entries).name

    def test_new_candidate_can_become_active_without_touching_old(self):
        self.add_package("first", "v1")
        old = self.entries.copy()
        self.select("first")
        self.assertEqual(self.selected(), "first")
        self.add_package("second", "v2")
        self.select("second")
        self.assertFalse(archive_issues(old, self.entries))
        self.assertFalse(package_layout_issues(self.entries))
        self.assertEqual(self.selected(), "second")

    def test_deleted_historical_file_rejected(self):
        self.add_package("first", "v1")
        old = self.entries.copy()
        self.entries.pop("palomar/first/Solution.lean")
        self.assertTrue(archive_issues(old, self.entries))

    def test_overwritten_historical_file_rejected(self):
        self.add_package("first", "v1")
        old = self.entries.copy()
        self.add_package("first", "v2")
        self.assertTrue(archive_issues(old, self.entries))

    def test_historical_additional_artifact_protected(self):
        self.add_package("first", "v1")
        path = "palomar/first/extra-proof.txt"
        self.entries[path] = ("100644", "blob", "original")
        old = self.entries.copy()
        self.entries[path] = ("100644", "blob", "changed")
        self.assertTrue(archive_issues(old, self.entries))

    def test_new_file_in_finalized_package_rejected(self):
        self.add_package("first", "v1")
        old = self.entries.copy()
        self.entries["palomar/first/extra.txt"] = ("100644", "blob", "extra")
        self.assertTrue(archive_issues(old, self.entries))

    def test_renamed_package_rejected(self):
        self.add_package("first", "v1")
        old = self.entries.copy()
        renamed = {p.replace("/first/", "/renamed/"): v for p, v in old.items()}
        self.assertTrue(archive_issues(old, renamed))

    def test_exact_authorized_unused_draft_can_be_removed(self):
        name, approved = next(iter(APPROVED_DRAFT_RETIREMENTS.items()))
        previous = {f"palomar/{name}/{file}": entry for file, entry in approved.items()}
        self.add_package("replacement", "v2")
        self.select("replacement")
        self.assertEqual(authorized_draft_retirements(previous, self.entries), {name})
        self.assertFalse(archive_issues(previous, self.entries))
        self.assertEqual(self.selected(), "replacement")

    def test_authorized_draft_partial_removal_rejected(self):
        name, approved = next(iter(APPROVED_DRAFT_RETIREMENTS.items()))
        previous = {f"palomar/{name}/{file}": entry for file, entry in approved.items()}
        current = dict(previous)
        current.pop(f"palomar/{name}/Solution.lean")
        self.assertTrue(archive_issues(previous, current))

    def test_authorized_draft_different_content_rejected(self):
        name, approved = next(iter(APPROVED_DRAFT_RETIREMENTS.items()))
        previous = {f"palomar/{name}/{file}": entry for file, entry in approved.items()}
        previous[f"palomar/{name}/formalization.yaml"] = ("100644", "blob", "different")
        self.assertTrue(archive_issues(previous, {}))

    def test_authorized_draft_extra_artifact_cannot_be_removed(self):
        name, approved = next(iter(APPROVED_DRAFT_RETIREMENTS.items()))
        previous = {f"palomar/{name}/{file}": entry for file, entry in approved.items()}
        previous[f"palomar/{name}/additional.txt"] = ("100644", "blob", "extra")
        self.assertTrue(archive_issues(previous, {}))

    def test_other_complete_package_removal_rejected(self):
        self.add_package("unapproved", "v1")
        self.assertTrue(archive_issues(self.entries, {}))

    def test_incomplete_candidate_rejected(self):
        self.add_package("first", "v1")
        self.entries.pop("palomar/first/comparator.json")
        self.assertTrue(package_layout_issues(self.entries))

    def test_root_duplicate_rejected(self):
        self.add_package("first", "v1")
        self.select("first")
        (self.root / "Challenge.lean").write_text("duplicate", encoding="utf-8")
        with self.assertRaises(ValueError):
            self.selected()

    def test_active_missing_artifact_rejected(self):
        self.add_package("first", "v1")
        self.select("first")
        (self.root / "palomar/first/Solution.lean").unlink()
        with self.assertRaises(ValueError):
            self.selected()

    def test_active_untracked_artifact_rejected(self):
        self.add_package("first", "v1")
        self.select("first")
        self.entries.pop("palomar/first/formalization.yaml")
        with self.assertRaises(ValueError):
            self.selected()

    def test_distinct_library_directories_rejected(self):
        self.add_package("first", "v1")
        self.add_package("second", "v2")
        self.select("first", "second")
        with self.assertRaises(ValueError):
            self.selected()

    def test_identical_packages_do_not_ambiguate_explicit_selection(self):
        self.add_package("first", "v1")
        self.add_package("second", "v1")
        self.select("second")
        self.assertEqual(self.selected(), "second")

    def test_parent_traversal_rejected(self):
        self.select("../escape")
        with self.assertRaises(ValueError):
            self.selected()


if __name__ == "__main__":
    unittest.main()
