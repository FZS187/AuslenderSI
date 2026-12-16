# Checks the study guide, shared documents and generated SQL.
# Guards the JSON and Markdown inputs to the Supabase catalog import.

import json
import unittest
from pathlib import Path
from unittest.mock import patch

from import_process import prepare_bundle, render_sql


CONTENT = Path(__file__).resolve().parent
MANIFEST = CONTENT / "study-permit" / "process.json"


class ImportTests(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))

    def prepare(self):
        with patch("import_process.json.loads", return_value=self.manifest):
            return prepare_bundle(MANIFEST)

    def test_seed_matches_source_files(self):
        seed = CONTENT.parent / "supabase" / "seed.sql"
        self.assertEqual(seed.read_text(encoding="utf-8"), render_sql(prepare_bundle(MANIFEST)))

    def test_study_guide(self):
        guide = self.prepare()
        self.assertEqual(len(guide["steps"]), 6)
        self.assertEqual(len(guide["documents"]), 10)
        for number, key in enumerate(self.manifest["checklist"], 1):
            self.assertEqual(guide["documents"][key]["polozaj_na_seznamu"], number)
        self.assertNotIn("polozaj_na_seznamu", guide["documents"]["study-permit-card"])
        links = guide["steps"][0]["opis"]["_meta"]["documents"]
        self.assertEqual(links[0]["roles"], ["potreban", "za_preuzimanje"])
        self.assertTrue(next(link for link in links if link["slug"] == "health-insurance")["condition"]["sr"])
        for step, original in zip(guide["steps"], self.manifest["steps"]):
            path = MANIFEST.parent / original["markdown"]["sr"]
            self.assertEqual(step["opis"]["sr"], path.read_text(encoding="utf-8").strip())

    def test_reuse_keeps_requirements_on_each_step(self):
        passport = self.manifest["steps"][0]["documents"][2]
        self.manifest["steps"][1]["documents"].append({**passport, "requirement": "optional"})
        guide = self.prepare()
        self.assertEqual(len(guide["documents"]), 10)
        self.assertEqual(guide["steps"][1]["opis"]["_meta"]["documents"][0]["requirement"], "optional")
        self.assertEqual(guide["steps"][0]["opis"]["_meta"]["documents"][2]["requirement"], "required")

    def test_conflicting_shared_document(self):
        passport = self.manifest["steps"][0]["documents"][2]
        self.manifest["steps"][1]["documents"].append({**passport, "title": {"en": "Different"}})
        with self.assertRaisesRegex(ValueError, "conflicting definitions"):
            self.prepare()

    def test_invalid_checklist(self):
        for invalid in (["passport", "passport"], ["unknown"]):
            self.manifest["checklist"] = invalid
            with self.assertRaisesRegex(ValueError, "checklist"):
                self.prepare()

    def test_drafts_cannot_be_imported(self):
        self.manifest["status"] = "draft"
        with self.assertRaisesRegex(ValueError, "drafts"):
            render_sql(self.prepare())
