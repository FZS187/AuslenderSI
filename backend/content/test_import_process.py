# Checks the study guide, shared documents and generated SQL.
# Guards the JSON and Markdown inputs to the Supabase catalog import.

import json
import re
import unittest
from pathlib import Path
from unittest.mock import patch

from import_process import prepare_bundle, prepare_guide, published_catalog, render_sql, seed_sql, split_markdown_sections
from translate_process import make_draft, plan_translation


CONTENT = Path(__file__).resolve().parent
MANIFEST = CONTENT / "study-permit" / "process.json"


class ImportTests(unittest.TestCase):
    def setUp(self):
        self.manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))

    def prepare(self):
        return prepare_bundle(MANIFEST, self.manifest, include_translations=False)

    def test_seed_matches_source_files(self):
        seed = CONTENT.parent / "supabase" / "seed.sql"
        self.assertEqual(seed.read_text(encoding="utf-8"), seed_sql(published_catalog(CONTENT)))

    def test_seed_lists_each_published_guide_once(self):
        expected_codes = []
        for path in CONTENT.rglob("process.json"):
            manifest = json.loads(path.read_text(encoding="utf-8"))
            if manifest["status"] == "published":
                expected_codes.append(manifest["code"])

        seed = CONTENT.parent / "supabase" / "seed.sql"
        seed_codes = re.findall(r"^-- Guide: (\S+)$", seed.read_text(encoding="utf-8"), re.MULTILINE)
        self.assertCountEqual(seed_codes, expected_codes)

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

    def test_reviewed_segments_survive_inserting_a_markdown_bullet(self):
        path = ("steps", "prepare", "markdown")
        source = {path: "## actions | Pripremi\n\n- Prva rečenica.\n- Druga rečenica."}
        _, _, hashes = plan_translation(source, [])
        reviewed = {path: "## actions | Prepare\n\n- First sentence.\n- Second sentence."}
        source[path] = source[path].replace("- Druga", "- Nova rečenica.\n- Druga")
        plan, missing, updated_hashes = plan_translation(source, [(reviewed, hashes)])
        self.assertEqual(missing, ["Nova rečenica."])
        draft = make_draft(plan, {"Nova rečenica.": "New sentence."}, updated_hashes, "en")
        self.assertEqual(draft["steps"]["prepare"]["markdown"],
                         "## actions | Prepare\n\n- First sentence.\n- New sentence.\n- Second sentence.")

    def test_drafts_cannot_be_imported(self):
        self.manifest["status"] = "draft"
        with self.assertRaisesRegex(ValueError, "drafts"):
            render_sql(self.prepare())

    def test_published_guides_use_structured_bullets(self):
        for manifest_path, count in ((MANIFEST, 6), (CONTENT / "tax-number" / "process.json", 4)):
            steps = prepare_bundle(manifest_path)["steps"]
            self.assertEqual(len(steps), count)
            for step in steps:
                description = step["opis"]
                sections = description["_meta"]["sections"]["sr"]
                self.assertTrue(sections)
                for section in sections:
                    self.assertTrue(section["items"])
                    self.assertNotIn(" | ", section["title"])
                    self.assertIn(f"## {section['title']}\n\n{section['markdown']}", description["sr"])

    def test_structured_sections_preserve_order_and_clean_the_fallback(self):
        guide = "## actions | Prepare\n\n- Sign the form.\n- Attach ID.\n\n## location | Where\n\n- Apply at FURS."
        fallback, sections = prepare_guide(guide, "en", "test/en")
        self.assertEqual(sections, [
            {"type": "actions", "title": "Prepare", "markdown": "- Sign the form.\n- Attach ID.",
             "items": ["Sign the form.", "Attach ID."]},
            {"type": "location", "title": "Where", "markdown": "- Apply at FURS.", "items": ["Apply at FURS."]},
        ])
        self.assertEqual(fallback, "## Prepare\n\n- Sign the form.\n- Attach ID.\n\n## Where\n\n- Apply at FURS.")

    def test_structured_sections_reject_invalid_headings_and_bullets(self):
        for guide in ("## other | Where\n\n- Apply.", "## actions | Prepare", "## actions | Prepare\n\nSign it.",
                      "## actions | Prepare\n\n- Sign it.\n\n## Where\n\n- Apply."):
            with self.subTest(guide=guide), self.assertRaisesRegex(ValueError, "test/en section"):
                prepare_guide(guide, "en", "test/en")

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
