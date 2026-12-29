# Exercises file saves, validation failures and local database recovery.
# Checks the watcher's use of the administrative importer and seed generator.

import json
import shutil
import tempfile
import unittest
from concurrent.futures import Future
from pathlib import Path
from unittest.mock import patch

from import_process import CONTENT
from translate_process import DeepLAccessError, make_draft, plan_translation, source_fields, translate_published
from watch_content import ContentWatcher


class WatchTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.folder = Path(temp.name).resolve()
        self.guide = self.folder / "study-permit"
        shutil.copytree(CONTENT / "study-permit", self.guide,
                        ignore=shutil.ignore_patterns("drafts", "translations"))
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

    def test_only_reviewed_translation_triggers_sync(self):
        source = source_fields(self.manifest)
        plan, missing, hashes = plan_translation(source, [])
        translation = make_draft(plan, {value: value for value in missing}, hashes, "en")
        translation["steps"][self.data["steps"][0]["slug"]]["title"] = "Reviewed step title"
        for name in ("drafts", "translations"):
            (self.guide / name).mkdir()
        draft = self.guide / "drafts" / "en.json"
        draft.write_text(json.dumps(translation), encoding="utf-8")
        self.settle()
        self.apply.assert_not_called()

        reviewed = self.guide / "translations" / "en.json"
        reviewed.write_text(draft.read_text(encoding="utf-8"), encoding="utf-8")
        self.settle()
        self.apply.assert_called_once()
        self.assertIn("Reviewed step title", self.apply.call_args.args[0])
        self.assertNotEqual(self.seed.read_bytes(), self.initial)

    def test_seed_retry_after_successful_import(self):
        self.markdown.write_text("New text", encoding="utf-8")
        with patch("watch_content.write_sql", side_effect=PermissionError("Seed locked")), self.assertLogs("content"):
            self.settle()
        self.assertEqual(self.seed.read_bytes(), self.initial)
        self.watcher.retry_at = 0
        self.watcher.poll()
        self.apply.assert_called_once()
        self.assertIn("New text", self.seed.read_text(encoding="utf-8"))

    def test_translation_scheduled_on_start_and_after_stable_changes(self):
        worker = self.enterContext(patch("watch_content.ThreadPoolExecutor")).return_value
        job = Future()
        worker.submit.return_value = job
        clock = self.enterContext(patch("watch_content.time.monotonic", return_value=100))
        self.watcher = ContentWatcher(self.folder, self.seed, translation_worker=worker)
        self.settle()
        worker.submit.assert_called_once_with(translate_published, self.folder)
        self.apply.assert_called_once()
        self.markdown.write_text("New instruction", encoding="utf-8")
        self.settle()
        clock.return_value = 111
        self.watcher.poll()
        self.assertEqual(worker.submit.call_count, 1)
        job.set_result(True)
        self.watcher.poll()
        self.assertEqual(worker.submit.call_count, 2)
        self.watcher.poll()
        self.assertEqual(worker.submit.call_count, 2)

    def test_access_error_disables_translation_but_keeps_sync(self):
        worker = self.enterContext(patch("watch_content.ThreadPoolExecutor")).return_value
        job = Future()
        job.set_exception(DeepLAccessError("Quota reached"))
        worker.submit.return_value = job
        self.watcher = ContentWatcher(self.folder, self.seed, translation_worker=worker)
        self.settle()
        self.watcher.poll()
        self.assertIsNone(self.watcher.translation_worker)
        self.markdown.write_text("Source update", encoding="utf-8")
        self.settle()
        worker.submit.assert_called_once()
        self.assertEqual(self.apply.call_count, 2)

    def test_batch_reuses_drafts_and_skips_unpublished_guides(self):
        second = self.folder / "second"
        shutil.copytree(self.guide, second)
        (second / "process.json").write_text(json.dumps({**self.data, "status": "draft"}), encoding="utf-8")
        self.enterContext(patch("translate_process.read_key", return_value="test-key"))
        request = self.enterContext(patch("translate_process.request_translations",
                                          side_effect=lambda values, lang, key: {v: v for v in values}))
        self.assertTrue(translate_published(self.folder))
        self.assertEqual(request.call_count, 2)
        self.assertFalse((second / "drafts").exists())
        self.assertFalse((self.guide / "translations").exists())
        request.reset_mock()
        self.assertTrue(translate_published(self.folder))
        request.assert_not_called()
        self.settle()
        self.apply.assert_not_called()
