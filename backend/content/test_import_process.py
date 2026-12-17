# Checks the study guide, shared documents and generated SQL.
# Guards the JSON and Markdown inputs to the Supabase catalog import.

import json
import unittest
from pathlib import Path
from unittest.mock import patch

from import_process import prepare_bundle, published_catalog, render_sql, seed_sql, split_markdown_sections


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
        self.assertEqual(seed.read_text(encoding="utf-8"), seed_sql(published_catalog(CONTENT)))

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

    def test_sections_for_study_guide(self):
        steps = self.prepare()["steps"]
        sections = [step["opis"]["_meta"]["sections"]["sr"] for step in steps]
        self.assertEqual([len(items) for items in sections], [9, 2, 2, 1, 2, 2])
        guide = steps[0]["opis"]["sr"]
        self.assertEqual([item["title"] for item in sections[0]],
                         [line.removeprefix("## ") for line in guide.splitlines() if line.startswith("## ")])
        form = sections[0][4]
        self.assertEqual(form["title"], "Kako se popunjava obrazac?")
        start = guide.index("\n", guide.index("## " + form["title"]))
        end = guide.index("\n## Gde se predaje zahtev?", start)
        self.assertEqual(form["markdown"], guide[start:end].strip("\n"))

    def test_sections_preserve_intro_and_formatting(self):
        body = "### Details\n\n- **Document**\n- [Form](https://example.com/form)"
        markdown = f"Read this first.\n\n## Prepare ##\n\n{body}\n\n## Submit\n\nSign here."
        self.assertEqual(split_markdown_sections(markdown, "en"), [
            {"title": "Introduction", "markdown": "Read this first."},
            {"title": "Prepare", "markdown": body},
            {"title": "Submit", "markdown": "Sign here."},
        ])

    def test_sections_ignore_headings_in_code(self):
        body = "````md\n## Example\n```\n## Still fenced\n````\n\n~~~\n## Second example\n~~~\n\n    ## Indented code"
        markdown = f"## Examples\n\n{body}\n\n## Next\n\nContinue."
        self.assertEqual(split_markdown_sections(markdown, "en"), [
            {"title": "Examples", "markdown": body},
            {"title": "Next", "markdown": "Continue."},
        ])

    def test_sections_by_language_with_full_text_fallback(self):
        step = self.manifest["steps"][0]
        for field in ("title", "summary"):
            step[field].update({"sl": "Navodila", "en": "Instructions"})
        step["markdown"].update({"sl": "step.sl.md", "en": "step.en.md"})
        guides = {"sr": "## Priprema\n\nPripremi obrazac.",
                  "sl": "## Priprava\n\nPripravi obrazec.",
                  "en": "Sign the form."}
        with patch("import_process.read_markdown", return_value=guides):
            self.manifest["steps"] = [step]
            self.manifest["checklist"] = [item["slug"] for item in step["documents"]]
            description = self.prepare()["steps"][0]["opis"]
        self.assertEqual(description["_meta"]["sections"], {
            "sr": [{"title": "Priprema", "markdown": "Pripremi obrazac."}],
            "sl": [{"title": "Priprava", "markdown": "Pripravi obrazec."}],
            "en": [],
        })
        self.assertEqual({language: description[language] for language in guides}, guides)
