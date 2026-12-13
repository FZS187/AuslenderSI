# Validates a process bundle and generates transactional PostgreSQL import SQL.
# Bridges reviewed AuslenderSI content and the active Supabase catalog.

import argparse
import json
import re
from pathlib import Path
from urllib.parse import urlsplit
from uuid import NAMESPACE_URL, uuid5


LANGUAGES = {"sr", "sl", "en"}
TARGETS = {"ALL", "EU", "NON_EU"}
DOCUMENT_TYPES = {"obrazac", "potvrda", "licni_dokument", "ostalo"}
DOCUMENT_ROLES = {"potreban", "za_preuzimanje", "dobijate"}


def require(condition, label):
    if not condition:
        raise ValueError(f"Invalid or missing {label}")


def text(value):
    return isinstance(value, str) and bool(value.strip())


def localized(value, label):
    require(isinstance(value, dict) and bool(value), label)
    require(value.keys() <= LANGUAGES and all(map(text, value.values())), label)
    return value


def identifier(value, label):
    require(text(value) and re.fullmatch(r"[a-z0-9]+(?:[-_][a-z0-9]+)*", value), label)
    return value


def order(value, label):
    require(type(value) is int and 0 < value <= 2_147_483_647, label)
    return value


def unique(values, label):
    require(len(values) == len(set(values)), f"{label} (duplicate values)")


def https_url(value, label):
    require(text(value) and not any(ch.isspace() for ch in value), label)
    parts = urlsplit(value)
    require(parts.scheme == "https" and parts.hostname and not parts.username and not parts.password, label)
    return value


def catalog_id(*keys):
    return str(uuid5(NAMESPACE_URL, "auslendersi/catalog/" + "/".join(keys)))


def read_markdown(files, folder):
    markdown = {}
    for language, filename in localized(files, "step markdown").items():
        path = (folder / filename).resolve()
        require(path.is_relative_to(folder) and path.suffix == ".md", "Markdown file path")
        markdown[language] = path.read_text(encoding="utf-8").strip()
    return localized(markdown, "step Markdown text")


def prepare_document(document, code, step_slug, target, position):
    slug = identifier(document["slug"], "document slug")
    title = localized(document["title"], f"{slug} title")
    summary = localized(document["summary"], f"{slug} summary")
    details = localized(document["details"], f"{slug} details")
    authority = localized(document["authority"], f"{slug} authority")
    require(document["type"] in DOCUMENT_TYPES, f"{slug} type")
    roles = document["roles"]
    require(isinstance(roles, list) and bool(roles) and all(role in DOCUMENT_ROLES for role in roles),
            f"{slug} roles")
    unique(roles, f"{slug} roles")
    requirement = document["requirement"]
    require(requirement in {"required", "conditional", "optional"}, f"{slug} requirement")
    condition = localized(document["condition"], f"{slug} condition") if requirement == "conditional" else None
    url = document.get("url")
    if url is not None or "za_preuzimanje" in roles:
        https_url(url, f"{slug} download URL")
    return {
        "id": catalog_id(code, "step", step_slug, "document", slug),
        "naziv": title,
        "kratek_opis": summary,
        "podroben_opis": {
            **details,
            "_meta": {
                "slug": slug, "type": document["type"], "roles": roles,
                "requirement": requirement, "condition": condition, "order": position,
            },
        },
        "pristojna_ustanova": authority,
        "obrazec_url": url,
        "ciljna_skupina": target,
    }


def prepare_step(step, folder, code, target):
    slug = identifier(step["slug"], "step slug")
    markdown = read_markdown(step["markdown"], folder)
    title = localized(step["title"], f"{slug} title")
    summary = localized(step["summary"], f"{slug} summary")
    require(markdown.keys() <= title.keys() and markdown.keys() <= summary.keys(), f"{slug} translations")
    require(type(step["required"]) is bool, f"{slug} required flag")
    require(isinstance(step["sources"], list) and bool(step["sources"]), f"{slug} sources")
    sources = []
    for source in step["sources"]:
        require(text(source["title"]), f"{slug} source title")
        sources.append({"title": source["title"], "url": https_url(source["url"], f"{slug} source URL")})
    unique([source["url"] for source in sources], f"{slug} source URLs")

    require(isinstance(step["documents"], list), f"{slug} documents")
    documents = [
        prepare_document(document, code, slug, target, position)
        for position, document in enumerate(step["documents"], start=1)
    ]
    unique([document["id"] for document in documents], f"{slug} document slugs")
    unique([document["obrazec_url"] for document in documents if document["obrazec_url"]],
           f"{slug} document URLs")
    return {
        "id": catalog_id(code, "step", slug),
        "vrstni_red": order(step["order"], f"{slug} order"),
        "naziv": title,
        "opis": {
            **markdown,
            "_meta": {"slug": slug, "summary": summary, "required": step["required"], "sources": sources},
        },
        "ciljna_skupina": target,
        "documents": documents,
    }


def prepare_bundle(path):
    manifest = json.loads(path.read_text(encoding="utf-8"))
    code = identifier(manifest["code"], "process code")
    target = manifest["target"]
    status = manifest["status"]
    require(target in TARGETS, "process target")
    require(status in {"draft", "published"}, "process status")
    require(isinstance(manifest["steps"], list) and bool(manifest["steps"]), "process steps")
    steps = [prepare_step(step, path.parent, code, target) for step in manifest["steps"]]
    unique([step["id"] for step in steps], "step slugs")
    unique([step["vrstni_red"] for step in steps], "step positions")
    return {
        "koda": code,
        "naziv": localized(manifest["title"], "process title"),
        "opis": {
            **localized(manifest["summary"], "process summary"),
            "_meta": {"target": target, "status": status},
        },
        "vrstni_red": order(manifest["order"], "process order"),
        "steps": steps,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--output", type=Path, help="New or existing SQL file to write")
    parser.add_argument("--preview", action="store_true", help="List ordered steps and related documents")
    args = parser.parse_args()
    try:
        manifest_path = args.manifest.resolve()
        bundle = prepare_bundle(manifest_path)
        if args.output:
            require(bundle["opis"]["_meta"]["status"] == "published",
                    "publication status (drafts must stay off the public database)")
            output_path = args.output.resolve()
            require(output_path.suffix.lower() == ".sql", "SQL output file extension")
            template = Path(__file__).with_name("import_process.sql").resolve()
            require(output_path != template, "SQL output file (would replace the import template)")
            # Keep manifest strings inside the SQL literal and the surrounding DO block.
            payload = json.dumps(bundle, ensure_ascii=False).replace("'", "''").replace("$", r"\u0024")
            sql = template.read_text(encoding="utf-8").replace("__PROCESS_JSON__", payload, 1)
            output_path.write_text(sql, encoding="utf-8")
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.exit(1, f"Content import failed: {error}\n")
    print(f"Validated {bundle['koda']}: {len(bundle['steps'])} step(s).")
    if args.preview:
        for step in sorted(bundle["steps"], key=lambda row: row["vrstni_red"]):
            title = step["naziv"].get("sr") or next(iter(step["naziv"].values()))
            print(f"{step['vrstni_red']}. {title}")
            for document in step["documents"]:
                title = document["naziv"].get("sr") or next(iter(document["naziv"].values()))
                metadata = document["podroben_opis"]["_meta"]
                roles = ", ".join(metadata["roles"])
                print(f"   - {title} [{roles}, {metadata['requirement']}]")


if __name__ == "__main__":
    main()
