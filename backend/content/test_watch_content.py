# Exercises file saves, validation failures and local database recovery.
# Checks the watcher's use of the administrative importer and seed generator.

import json
import shutil
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from import_process import CONTENT
from watch_content import ContentWatcher


class WatchTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.folder = Path(temp.name).resolve()
        self.guide = self.folder / "study-permit"
        shutil.copytree(CONTENT / "study-permit", self.guide)
        self.manifest = self.guide / "process.json"
        self.data = json.loads(self.manifest.read_text(encoding="utf-8"))
        self.markdown = self.guide / self.data["steps"][0]["markdown"]["sr"]
        self.seed = self.folder / "seed.sql"
        self.watcher = ContentWatcher(self.folder, self.seed)
        self.apply = self.enterContext(patch("watch_content.apply_local"))
        self.settle()
        self.apply.assert_called_once()
        self.initial = self.seed.read_bytes()
        self.apply.reset_mock()

    def settle(self):
        self.watcher.poll()
        self.watcher.poll()

    def test_rapid_edits_and_repeated_saves(self):
        self.markdown.write_text("First edit", encoding="utf-8")
        self.watcher.poll()
        self.apply.assert_not_called()
        self.markdown.write_text("## Updated\n\nLast edit", encoding="utf-8")
        self.settle()
        self.markdown.write_text("## Updated\n\nLast edit", encoding="utf-8")
        self.settle()
        self.apply.assert_called_once()
        self.assertIn("Last edit", self.apply.call_args.args[0])
        self.assertNotIn("First edit", self.seed.read_text(encoding="utf-8"))

    def test_invalid_then_repaired_manifest_with_new_markdown(self):
        self.manifest.write_text("{", encoding="utf-8")
        with self.assertLogs("content", "ERROR") as errors:
            self.settle()
        self.assertIn("process.json", errors.output[0])
        self.data["steps"][0]["markdown"]["sr"] = "replacement.sr.md"
        self.manifest.write_text(json.dumps(self.data), encoding="utf-8")
        with self.assertLogs("content", "ERROR"):
            self.settle()
        self.apply.assert_not_called()
        self.assertEqual(self.seed.read_bytes(), self.initial)
        (self.guide / "replacement.sr.md").write_text("Repaired", encoding="utf-8")
        self.settle()
        self.apply.assert_called_once()
        self.assertIn("Repaired", self.seed.read_text(encoding="utf-8"))

    def test_database_retry_without_another_save(self):
        self.apply.side_effect = [RuntimeError("Offline"), None]
        self.markdown.write_text("Updated instruction", encoding="utf-8")
        with self.assertLogs("content", "ERROR"), patch("watch_content.time.monotonic", return_value=10):
            self.settle()
            self.watcher.poll()
        self.apply.assert_called_once()
        self.assertEqual(self.seed.read_bytes(), self.initial)
        with patch("watch_content.time.monotonic", return_value=16):
            self.watcher.poll()
        self.assertEqual(self.apply.call_count, 2)
        self.assertIn("Updated instruction", self.seed.read_text(encoding="utf-8"))

    def test_draft_then_published_and_missing_guide(self):
        second = self.folder / "second"
        shutil.copytree(self.guide, second)
        self.data.update(code="second", status="draft")
        path = second / "process.json"
        path.write_text(json.dumps(self.data), encoding="utf-8")
        self.settle()
        self.apply.assert_not_called()
        self.data["status"] = "published"
        path.write_text(json.dumps(self.data), encoding="utf-8")
        self.settle()
        self.apply.assert_called_once()
        self.assertNotIn("prvo_dovoljenje", self.apply.call_args.args[0])
        seed = self.seed.read_text(encoding="utf-8")
        self.assertIn("-- Guide: second", seed)
        self.assertIn("-- Guide: prvo_dovoljenje", seed)
        path.unlink()
        self.watcher = ContentWatcher(self.folder, self.seed)
        with self.assertLogs("content", "ERROR"):
            self.settle()
        self.assertEqual(self.seed.read_text(encoding="utf-8"), seed)
        self.apply.assert_called_once()

    def test_sync_only_changed_guides_and_keep_the_complete_seed(self):
        second = self.folder / "second"
        shutil.copytree(self.guide, second)
        second_data = {**self.data, "code": "second"}
        (second / "process.json").write_text(json.dumps(second_data), encoding="utf-8")
        second_markdown = second / second_data["steps"][0]["markdown"]["sr"]
        second_markdown.write_text("Original second guide instructions.", encoding="utf-8")
        self.settle()
        self.apply.reset_mock()

        self.markdown.write_text("First guide changed on its own.", encoding="utf-8")
        self.settle()

        self.apply.assert_called_once()
        batch = self.apply.call_args.args[0]
        seed = self.seed.read_text(encoding="utf-8")
        self.assertIn("First guide changed on its own.", batch)
        self.assertNotIn("Original second guide instructions.", batch)
        self.assertIn("First guide changed on its own.", seed)
        self.assertIn("Original second guide instructions.", seed)
        self.apply.reset_mock()

        self.markdown.write_text("First guide changed again.", encoding="utf-8")
        second_markdown.write_text("Second guide changed too.", encoding="utf-8")
        self.settle()

        self.apply.assert_called_once()
        batch = self.apply.call_args.args[0]
        seed = self.seed.read_text(encoding="utf-8")
        for revised in ("First guide changed again.", "Second guide changed too."):
            with self.subTest(instructions=revised):
                self.assertIn(revised, batch)
                self.assertIn(revised, seed)
        self.assertNotIn("Original second guide instructions.", seed)

    def test_seed_retry_after_successful_import(self):
        self.markdown.write_text("New text", encoding="utf-8")
        with patch("watch_content.write_sql", side_effect=PermissionError("Seed locked")), self.assertLogs("content"):
            self.settle()
        self.assertEqual(self.seed.read_bytes(), self.initial)
        self.watcher.retry_at = 0
        self.watcher.poll()
        self.apply.assert_called_once()
        self.assertIn("New text", self.seed.read_text(encoding="utf-8"))
