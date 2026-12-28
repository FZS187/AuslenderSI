# Generates DeepL translation drafts for AuslenderSI guides.
# Keeps machine translations outside the inputs watched by the Supabase importer.

import argparse
import hashlib
import json
import logging
import os
import re
import time
from urllib.error import HTTPError
from urllib.request import Request, urlopen

from import_process import (
    CONTENT, flatten_translation, identifier, prepare_bundle, read_markdown,
    require, text, translation_slots, write_sql,
)


LOG = logging.getLogger("content.translation")
TARGETS = {"sl": "SL", "en": "EN-GB"}
DEEPL_URL = "https://api-free.deepl.com/v2/translate"
KEY_FILE = CONTENT.parents[1] / ".env.deepl"
MARKDOWN_LINE = re.compile(r"(## [a-z][a-z_-]* \| |- )(.+)")
PROTECTED_TEXT = re.compile(
    r"https?://\S+|\b(?:DR-02|FURS|eDavki|EMŠO|Razlog vpisa|Davčna številka|"
    r"Potrdilo o dodeljeni davčni številki|Finančna uprava Republike Slovenije|"
    r"Generalni finančni urad|Posebni finančni urad)\b|\b\d+(?:[.,]\d+)*\b"
)


class DeepLAccessError(RuntimeError):
    """Translation needs a valid key or available quota."""


def read_key(*, required=True):
    key = os.environ.get("DEEPL_AUTH_KEY", "").strip()
    if not key and KEY_FILE.exists():
        for line in KEY_FILE.read_text(encoding="utf-8-sig").splitlines():
            name, _, value = line.partition("=")
            if name.strip() == "DEEPL_AUTH_KEY":
                key = value.strip().strip("\"'")
                break
    if not key and required:
        raise ValueError(f"Set DEEPL_AUTH_KEY in {KEY_FILE} or the environment")
    return key


def request_translations(texts, language, key):
    results = {}
    while texts:
        count = min(len(texts), 50)
        while True:
            batch = texts[:count]
            body = json.dumps({"text": batch, "source_lang": "SR",
                               "target_lang": TARGETS[language]}, ensure_ascii=False).encode("utf-8")
            if len(body) < 128 * 1024:
                break
            require(count > 1, "DeepL request size")
            count //= 2
        request = Request(DEEPL_URL, body, method="POST", headers={
            "Authorization": f"DeepL-Auth-Key {key}",
            "Content-Type": "application/json; charset=utf-8",
        })
        for attempt in range(3):
            try:
                with urlopen(request, timeout=30) as response:
                    translations = json.loads(response.read().decode("utf-8"))["translations"]
                break
            except HTTPError as error:
                if error.code not in (429, 500, 502, 503, 504, 529) or attempt == 2:
                    hints = {403: "check the API key and plan", 456: "translation quota reached"}
                    error_type = DeepLAccessError if error.code in hints else RuntimeError
                    raise error_type(f"DeepL HTTP {error.code}: {hints.get(error.code, 'check the API status')}") from None
                delay = 2 ** attempt
                LOG.warning("DeepL HTTP %d for %s. Retrying in %ds.", error.code, language, delay)
                time.sleep(delay)
        require(len(translations) == count and all(text(row.get("text")) for row in translations),
                "DeepL response")
        results.update((source, row["text"].strip()) for source, row in zip(batch, translations))
        texts = texts[count:]
    return results


def segments(path, value):
    if path[-1] != "markdown":
        return [("", value)]
    lines = []
    for line in value.split("\n"):
        if not line.strip():
            lines.append(("", ""))
        else:
            match = MARKDOWN_LINE.fullmatch(line)
            require(match, f"{'/'.join(path)} typed Markdown heading or bullet")
            lines.append(match.groups())
    return lines


def source_fields(manifest_path, *, include_inline=False):
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    bundle = prepare_bundle(manifest_path, manifest, include_translations=False)
    fields = {path: {lang: value for lang, value in values.items() if lang in ("sr", *TARGETS)}
              for path, values in translation_slots(bundle).items()}
    for step in manifest["steps"]:
        fields["steps", step["slug"], "markdown"] = read_markdown(
            step["markdown"], manifest_path.parent)
    return fields if include_inline else {path: values["sr"] for path, values in fields.items()}


def load_previous(path):
    if not path.exists():
        return {}, {}
    data = json.loads(path.read_text(encoding="utf-8"))
    return flatten_translation(data), data.get("_source", {})


def plan_translation(source, previous):
    planned = {}
    missing = {}
    hashes = {}
    for path, value in source.items():
        name = "/".join(path)
        units = segments(path, value)
        hashes[name] = [hashlib.sha256((prefix + original).encode("utf-8")).hexdigest()
                        for prefix, original in units]
        candidates = [(old_hashes.get(name, []), segments(path, old_fields[path]))
                      for old_fields, old_hashes in previous if path in old_fields]
        reusable = {}
        for history, old in reversed(candidates):
            reusable.update((digest, translated) for digest, (_, translated) in zip(history, old))
        lines = []
        for index, (prefix, original) in enumerate(units):
            translated = reusable.get(hashes[name][index])
            if original and translated is None:
                missing[original] = None
            lines.append((prefix, original, translated))
        planned[path] = lines
    return planned, list(missing), hashes


def make_draft(plan, translations, hashes, language):
    draft = {"_source": hashes}
    for path, lines in plan.items():
        result = []
        for prefix, original, reused in lines:
            value = reused if reused is not None else (translations[original] if original else "")
            if prefix:
                require("\n" not in value and "\r" not in value, f"{language} Markdown line")
            if reused is None and any(token not in value for token in PROTECTED_TEXT.findall(original)):
                LOG.warning("Review form names, links or numbers in %s/%s.", language, "/".join(path))
            result.append(prefix + value)
        target = draft
        for part in path[:-1]:
            target = target.setdefault(part, {})
        target[path[-1]] = "\n".join(result)
    return draft


def translate_guide(folder, languages=TARGETS, *, dry_run=False, key=None, content=CONTENT):
    LOG.info("Checking translations for %s", folder.name)
    fields = source_fields(folder / "process.json", include_inline=True)
    source = {path: values["sr"] for path, values in fields.items()}
    _, _, source_hashes = plan_translation(source, [])
    for language in dict.fromkeys(languages):
        approved = folder / "translations" / f"{language}.json"
        draft_path = folder / "drafts" / f"{language}.json"
        approved_text, approved_hashes = load_previous(approved)
        draft_text, draft_hashes = load_previous(draft_path)
        # Inline titles and summaries can seed the first draft.
        inline = {path: values[language] for path, values in fields.items()
                  if language in values and path[-1] != "markdown"
                  and path not in approved_text and path not in draft_text}
        previous = [(approved_text, approved_hashes), (draft_text, draft_hashes),
                    (inline, source_hashes)]
        for path in sorted(content.glob(f"*/translations/{language}.json")):
            if path != approved:
                shared, hashes = load_previous(path)
                previous.append(({k: v for k, v in shared.items() if k[0] == "documents"}, hashes))
        plan, missing, hashes = plan_translation(source, previous)
        LOG.info("%s/%s: %d new segments, %d source characters",
                 folder.name, language, len(missing), sum(map(len, missing)))
        if dry_run:
            continue
        translations = request_translations(missing, language, key or read_key()) if missing else {}
        draft = make_draft(plan, translations, hashes, language)
        draft_fields = flatten_translation(draft)
        if draft_fields == approved_text and hashes == approved_hashes:
            LOG.info("%s/%s: Reviewed translation is up to date", folder.name, language)
            continue
        if draft_fields == draft_text and hashes == draft_hashes:
            LOG.info("%s/%s: Draft is ready for review", folder.name, language)
            continue
        draft_path.parent.mkdir(exist_ok=True)
        write_sql(draft_path, json.dumps(draft, ensure_ascii=False, indent=2) + "\n")
        LOG.info("Saved draft for review: %s", draft_path)


def translate_published(content=CONTENT):
    LOG.info("Checking published guides for translation drafts")
    try:
        key = read_key(required=False)
    except OSError as error:
        LOG.error("Cannot read DeepL key: %s", error)
        return False
    if not key:
        LOG.info("Translation disabled. Set DEEPL_AUTH_KEY to generate drafts.")
        return False
    success = True
    for manifest in sorted(content.glob("*/process.json")):
        try:
            data = json.loads(manifest.read_text(encoding="utf-8"))
            require(isinstance(data, dict), "process manifest")
            if data.get("status") == "published":
                translate_guide(manifest.parent, key=key, content=content)
        except DeepLAccessError as error:
            LOG.error("Automatic translation paused: %s. Restart the watcher after resolving it.", error)
            raise
        except (OSError, ValueError, RuntimeError, KeyError, TypeError) as error:
            LOG.error("Translation failed for %s: %s", manifest.parent.name, error)
            success = False
    LOG.info("Finished checking published guides for translation drafts")
    return success


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("guide", help="Guide directory under backend/content")
    parser.add_argument("--lang", nargs="+", choices=TARGETS, default=list(TARGETS))
    parser.add_argument("--dry-run", action="store_true", help="Count new source characters without calling DeepL")
    args = parser.parse_args()
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
    try:
        folder = CONTENT / identifier(args.guide, "guide directory")
        translate_guide(folder, args.lang, dry_run=args.dry_run)
    except (OSError, ValueError, RuntimeError, KeyError, TypeError) as error:
        LOG.error("Translation stopped for %s: %s", args.guide, error)
        return 1
    LOG.info("Translation run finished")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
