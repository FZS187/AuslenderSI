# Validates a process bundle and generates transactional PostgreSQL import SQL.
# Bridges reviewed AuslenderSI content and the active Supabase catalog.

import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path
from urllib.parse import urlsplit
from uuid import NAMESPACE_URL, uuid5


CONTENT = Path(__file__).resolve().parent
SEED = CONTENT.parent / "supabase" / "seed.sql"
LANGUAGES = {"sr", "sl", "en"}
TARGETS = {"ALL", "EU", "NON_EU"}
DOCUMENT_TYPES = {"obrazac", "potvrda", "licni_dokument", "ostalo"}
DOCUMENT_ROLES = {"potreban", "za_preuzimanje", "dobijate"}
INTRODUCTION_TITLES = {"sr": "Uvod", "sl": "Uvod", "en": "Introduction"}
SECTION_TYPES = {"actions", "eligibility", "location", "deadline", "fees", "warning", "result"}
SECTION_HEADING = re.compile(r"##([ \t].*)?")
TYPED_TITLE = re.compile(r"([a-z][a-z_-]*) \| (.+)")
BULLET_LINE = re.compile(r"-[ \t]+(\S.*)")
CODE_FENCE = re.compile(r" {0,3}(`{3,}|~{3,})(.*)")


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
        markdown[language] = path.read_text(encoding="utf-8").strip("\n")
    return localized(markdown, "step Markdown text")


def split_markdown_sections(markdown, language):
    sections = []
    section_title = None
    body = []
    open_fence = None

    for line in markdown.split("\n"):
        fence = CODE_FENCE.fullmatch(line)
        if open_fence:
            if (fence and fence[1][0] == open_fence[0]
                    and len(fence[1]) >= len(open_fence) and not fence[2].strip()):
                open_fence = None
        elif fence and (fence[1][0] == "~" or "`" not in fence[2]):
            open_fence = fence[1]
        else:
            heading = SECTION_HEADING.fullmatch(line)
            title = re.sub(r"[ \t]+#+[ \t]*$", "", heading[1] or "").strip() if heading else ""
            if title:
                # Keep paragraph spacing and indentation inside each Markdown block.
                previous = "\n".join(body).strip("\n")
                if section_title is not None or previous.strip():
                    sections.append({"title": section_title or INTRODUCTION_TITLES[language], "markdown": previous})
                section_title = title
                body = []
                continue
        body.append(line)

    if section_title is not None:
        sections.append({"title": section_title, "markdown": "\n".join(body).strip("\n")})
    return sections


def prepare_guide(markdown, language, label):
    sections = split_markdown_sections(markdown, language)
    if not any(TYPED_TITLE.match(section["title"]) for section in sections):
        return markdown, sections

    for section in sections:
        heading = TYPED_TITLE.fullmatch(section["title"])
        require(heading and heading[1] in SECTION_TYPES, f"{label} section heading: {section['title']}")
        items = []
        for line in section["markdown"].splitlines():
            if line.strip():
                bullet = BULLET_LINE.fullmatch(line)
                require(bullet, f"{label} section '{heading[2]}' must use one-line bullets")
                items.append(bullet[1].strip())
        require(items, f"{label} section '{heading[2]}' needs at least one bullet")
        section.update(type=heading[1], title=heading[2].strip(), items=items)

    # Keep a readable Markdown fallback for clients that do not use structured sections.
    fallback = "\n\n".join(f"## {section['title']}\n\n{section['markdown']}" for section in sections)
    return fallback, sections


def prepare_document(document):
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
        "id": catalog_id("document", slug),
        "naziv": title,
        "kratek_opis": summary,
        "podroben_opis": {
            **details,
            "_meta": {"slug": slug, "type": document["type"]},
        },
        "pristojna_ustanova": authority,
        "obrazec_url": url,
    }, {
        "slug": slug, "roles": roles, "requirement": requirement, "condition": condition,
    }


def prepare_step(step, folder, code, target, catalog):
    slug = identifier(step["slug"], "step slug")
    markdown = read_markdown(step["markdown"], folder)
    title = localized(step["title"], f"{slug} title")
    summary = localized(step["summary"], f"{slug} summary")
    require(markdown.keys() <= title.keys() and markdown.keys() <= summary.keys(), f"{slug} translations")
    sections = {}
    for language, guide in markdown.items():
        markdown[language], sections[language] = prepare_guide(guide, language, f"{slug}/{language}")
    require(type(step["required"]) is bool, f"{slug} required flag")
    require(isinstance(step["sources"], list) and bool(step["sources"]), f"{slug} sources")
    sources = []
    for source in step["sources"]:
        require(text(source["title"]), f"{slug} source title")
        sources.append({"title": source["title"], "url": https_url(source["url"], f"{slug} source URL")})
    unique([source["url"] for source in sources], f"{slug} source URLs")

    require(isinstance(step["documents"], list), f"{slug} documents")
    links = []
    for entry in step["documents"]:
        document, link = prepare_document(entry)
        key = link["slug"]
        require(catalog.setdefault(key, document) == document, f"conflicting definitions for {key}")
        links.append(link)
    unique([link["slug"] for link in links], f"{slug} document slugs")
    return {
        "id": catalog_id(code, "step", slug),
        "vrstni_red": order(step["order"], f"{slug} order"),
        "naziv": title,
        "opis": {
            **markdown,
            "_meta": {"slug": slug, "summary": summary, "required": step["required"],
                      "sources": sources, "documents": links,
                      "sections": sections},
        },
        "ciljna_skupina": target,
    }


def translation_slots(bundle):
    """Index the localized fields a reviewed translation may update."""
    slots = {
        ("title",): bundle["naziv"],
        ("summary",): bundle["opis"],
    }
    for step in bundle["steps"]:
        meta = step["opis"]["_meta"]
        prefix = ("steps", meta["slug"])
        slots[prefix + ("title",)] = step["naziv"]
        slots[prefix + ("summary",)] = meta["summary"]
        slots[prefix + ("markdown",)] = step["opis"]
        for link in meta["documents"]:
            if link["condition"] is not None:
                slots[prefix + ("conditions", link["slug"])] = link["condition"]
    for slug, document in bundle["documents"].items():
        for name, column in (("title", "naziv"), ("summary", "kratek_opis"),
                             ("details", "podroben_opis"), ("authority", "pristojna_ustanova")):
            slots[("documents", slug, name)] = document[column]
    return slots


def flatten_translation(data, prefix=()):
    require(isinstance(data, dict), "translation object")
    fields = {}
    for key, value in data.items():
        if not prefix and key == "_source":
            require(isinstance(value, dict), "translation source hashes")
            continue
        path = (*prefix, key)
        if isinstance(value, dict):
            require(value, f"translation field {'/'.join(path)}")
            fields.update(flatten_translation(value, path))
        else:
            require(text(value), f"translation field {'/'.join(path)}")
            fields[path] = value
    return fields


def apply_translation(bundle, language, translation):
    require(language in LANGUAGES - {"sr"}, f"translation language {language}")
    slots = translation_slots(bundle)
    fields = flatten_translation(translation)
    for paths, label in ((fields.keys() - slots.keys(), "unknown"),
                         (slots.keys() - fields.keys(), "missing")):
        require(not paths, f"{language} translation: {label} fields {', '.join('/'.join(p) for p in sorted(paths))}")

    for path, value in fields.items():
        destination = slots[path]
        if path[-1] == "markdown":
            value, sections = prepare_guide(value, language, f"{'/'.join(path)}/{language}")
            existing = destination["_meta"]["sections"]
            source_sections = existing.get("sr", [])
            if any("type" in section for section in source_sections):
                expected = [(s["type"], len(s["items"])) for s in source_sections]
                actual = [(s.get("type"), len(s.get("items", []))) for s in sections]
                require(actual == expected, f"{'/'.join(path)}/{language} section structure")
            existing[language] = sections
        destination[language] = value


def read_translations(bundle, folder):
    for path in sorted((folder / "translations").glob("*.json")):
        try:
            apply_translation(bundle, path.stem, json.loads(path.read_text(encoding="utf-8")))
        except (OSError, ValueError) as error:
            raise ValueError(f"{path.name}: {error}") from error


def prepare_bundle(path, manifest=None, *, include_translations=True):
    if manifest is None:
        manifest = json.loads(path.read_text(encoding="utf-8"))
    code = identifier(manifest["code"], "process code")
    target = manifest["target"]
    status = manifest["status"]
    require(target in TARGETS, "process target")
    require(status in {"draft", "published"}, "process status")
    require(isinstance(manifest["steps"], list) and bool(manifest["steps"]), "process steps")
    country = manifest.get("country")
    require(country is None or (text(country) and re.fullmatch("[A-Z]{2}", country)), "country code")
    catalog = {}
    steps = [prepare_step(step, path.parent, code, target, catalog) for step in manifest["steps"]]
    institutions = manifest.get("institutions", [])
    require(isinstance(institutions, list) and len(institutions) <= 32767, "process institutions")
    for institution in institutions:
        require(text(institution) and re.fullmatch(r"[a-z0-9]+(?:_[a-z0-9]+)*", institution),
                "institution code")
    unique(institutions, "process institutions")
    checklist = manifest["checklist"]
    require(isinstance(checklist, list) and len(checklist) <= 32767, "checklist")
    unique(checklist, "checklist")
    for position, key in enumerate(checklist, 1):
        require(key in catalog, f"checklist reference {key}")
        catalog[key]["polozaj_na_seznamu"] = position
    unique([step["id"] for step in steps], "step slugs")
    unique([step["vrstni_red"] for step in steps], "step positions")
    bundle = {
        "koda": code,
        "ciljna_skupina": target,
        "drzava_koda": country,
        "documents": catalog,
        "naziv": localized(manifest["title"], "process title"),
        "opis": {
            **localized(manifest["summary"], "process summary"),
            "_meta": {"target": target, "status": status},
        },
        "vrstni_red": order(manifest["order"], "process order"),
        "steps": steps,
    }
    if "institutions" in manifest:
        bundle["institutions"] = institutions
    if include_translations:
        read_translations(bundle, path.parent)
    return bundle


def render_sql(bundle):
    require(bundle["opis"]["_meta"]["status"] == "published",
            "publication status (drafts must stay off the public database)")
    template = Path(__file__).with_name("import_process.sql")
    # Keep manifest strings inside the SQL literal and the surrounding DO block.
    payload = json.dumps(bundle, ensure_ascii=False, indent=2).replace("'", "''").replace("$", r"\u0024")
    return template.read_text(encoding="utf-8").replace("__PROCESS_JSON__", payload, 1)


def merge_shared_document(canonical, incoming, slug):
    localized_fields = {"naziv", "kratek_opis", "podroben_opis", "pristojna_ustanova"}
    for field, value in incoming.items():
        if field in localized_fields:
            require(all(canonical[field][key] == value[key]
                        for key in canonical[field].keys() & value.keys()),
                    f"conflicting definitions for {slug}")
            canonical[field].update(value)
        else:
            require(canonical[field] == value, f"conflicting definitions for {slug}")


def published_catalog(folder):
    catalog = {}
    documents = {}
    for path in sorted(folder.rglob("process.json")):
        try:
            manifest = json.loads(path.read_text(encoding="utf-8"))
            require(isinstance(manifest, dict), "process manifest")
            if manifest.get("status") == "draft":
                continue
            bundle = prepare_bundle(path, manifest)
            code = bundle["koda"]
            require(code not in catalog, f"duplicate process code {code}")
            for slug, document in bundle["documents"].items():
                shared = {k: v for k, v in document.items() if k != "polozaj_na_seznamu"}
                # A reviewed language can come from any guide that uses this document.
                if slug not in documents:
                    documents[slug] = {k: dict(v) if isinstance(v, dict) else v for k, v in shared.items()}
                else:
                    merge_shared_document(documents[slug], shared, slug)
            catalog[code] = bundle
        except (OSError, ValueError, KeyError, TypeError) as error:
            raise ValueError(f"{path.relative_to(folder)}: {error}") from error
    for bundle in catalog.values():
        for slug, document in bundle["documents"].items():
            document.update(documents[slug])
    return {code: render_sql(bundle) for code, bundle in catalog.items()}


def seed_sql(catalog):
    require(catalog, "published guides")
    return "\n".join(f"-- Guide: {code}\n{sql}" for code, sql in catalog.items())


def write_sql(path, sql):
    if path.exists() and path.read_text(encoding="utf-8") == sql:
        return
    # Replace the destination only after the complete file has been flushed.
    temporary = None
    try:
        with tempfile.NamedTemporaryFile(
            dir=path.parent, delete=False, mode="w", encoding="utf-8", newline="\n"
        ) as file:
            temporary = Path(file.name)
            file.write(sql)
        temporary.replace(path)
    finally:
        if temporary is not None:
            temporary.unlink(missing_ok=True)


def apply_local(sql):
    try:
        subprocess.run(["docker", "exec", "-i", "supabase_db_backend", "psql", "-X", "-q",
                        "-U", "postgres", "-d", "postgres", "-v", "ON_ERROR_STOP=1",
                        "--single-transaction", "-f", "-"],
                       input=sql.encode("utf-8"), check=True, capture_output=True, timeout=30)
    except subprocess.CalledProcessError as error:
        lines = error.stderr.decode("utf-8", errors="replace").splitlines()
        message = next((line for line in lines if "ERROR:" in line), lines[0] if lines else "Docker failed")
        raise RuntimeError(message) from error


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("--output", type=Path, help="New or existing SQL file to write")
    parser.add_argument("--preview", action="store_true", help="List ordered steps and related documents")
    parser.add_argument("--apply-local", action="store_true", help="Import into the local Supabase Docker container")
    args = parser.parse_args()
    try:
        manifest_path = args.manifest.resolve()
        bundle = prepare_bundle(manifest_path)
        if args.output or args.apply_local:
            sql = render_sql(bundle)
        if args.output:
            output_path = args.output.resolve()
            require(output_path.suffix.lower() == ".sql", "SQL output file extension")
            template = Path(__file__).with_name("import_process.sql").resolve()
            require(output_path != template, "SQL output file (would replace the import template)")
            output_sql = seed_sql(published_catalog(CONTENT)) if output_path == SEED else sql
            write_sql(output_path, output_sql)
            print(f"Generated {output_path}.")
        if args.apply_local:
            apply_local(sql)
            print("Imported into local Supabase.")
    except (OSError, ValueError, KeyError, TypeError, RuntimeError, subprocess.TimeoutExpired) as error:
        parser.exit(1, f"Content import failed: {error}\n")
    print(f"Validated {bundle['koda']}: {len(bundle['steps'])} step(s).")
    if args.preview:
        for step in sorted(bundle["steps"], key=lambda row: row["vrstni_red"]):
            title = step["naziv"].get("sr") or next(iter(step["naziv"].values()))
            print(f"{step['vrstni_red']}. {title}")
            meta = step["opis"]["_meta"]
            for language, sections in meta["sections"].items():
                print(f"   {language}: {len(sections)} section(s)")
                for number, section in enumerate(sections, start=1):
                    print(f"      {number}. {section['title']}")
            for metadata in meta["documents"]:
                document = bundle["documents"][metadata["slug"]]
                title = document["naziv"].get("sr") or next(iter(document["naziv"].values()))
                roles = ", ".join(metadata["roles"])
                position = document.get("polozaj_na_seznamu", "-")
                print(f"   {position} {title} [{roles}, {metadata['requirement']}]")


if __name__ == "__main__":
    main()
