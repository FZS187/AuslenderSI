# Administrative content

Edit [process.json](study-permit/process.json) and the Markdown guides it references. Python validates the content and generates [the local Supabase seed](../supabase/seed.sql) for fresh databases.

## Translate a guide

Run the translation script from the repository root. Set DEEPL_AUTH_KEY in the local .env.deepl file at the repo root or in the environment. The existing Git ignore rule excludes the local key file. Use a DeepL API Developer key. The script reads Serbian Latin from the manifest and its referenced Markdown files. The default targets are Slovenian and British English.

```powershell
python -B -X utf8 backend/content/translate_process.py tax-number --dry-run
python -B -X utf8 backend/content/translate_process.py tax-number
```

The optional --lang argument accepts sl, en or both. The dry run reports new segments and source characters without calling DeepL. Drafts are written to the guide's own drafts/ directory. Review them against the Serbian source and verify conditions, deadlines, document names and official form labels. Copy the reviewed files into translations/ under the same guide directory. Keep the _source hashes so the next run can reuse reviewed segments and shared document text.

Each language file contains translated process text, step text keyed by step slug, and shared document text keyed by document slug. Conditions are stored on the step that uses the document. The importer keeps the existing process structure and database IDs and combines these strings with the Serbian manifest. Guides with inline translations remain supported.

## Automatically sync saved guides

Start Docker Desktop and [local Supabase](../README.md) with the current migrations. From the repository root, run the watcher once per editing session in a dedicated PowerShell terminal.

```powershell
python -B -X utf8 backend/content/watch_content.py
```

Wait for `Up to date`. The watcher imports all published guides on startup, including edits made while it was stopped. Save a referenced Markdown file, a `process.json`, or a reviewed JSON file in a guide’s `translations/` directory under `backend/content/`. The script’s JSON drafts and local key do not trigger an import. After two matching scans one second apart, the watcher validates the catalog and imports changed guides in one transaction into `supabase_db_backend`. It then atomically replaces the seed with all published guides. Refresh the browser to see the change. Press Ctrl+C to stop.

With a DeepL key available, the watcher also scans published guides for missing or changed Slovenian and English text on startup. It waits ten seconds after content saves before scanning again. Draft generation runs in the background, and current segments from reviewed files and existing drafts use no DeepL quota. Missing keys and translation failures do not interrupt imports. If DeepL rejects the key or the quota is exhausted, restart the watcher after resolving it.

To generate drafts for review in one pass, without changing Supabase or the seed, run:

```powershell
python -B -X utf8 backend/content/watch_content.py --drafts-only
```

- Each guide needs a unique code. Shared document descriptions must match across guides. Checklist positions can differ.
- A new draft stays local to the source files. Removing a previously published guide, changing its code or reverting it to draft pauses sync for review. Restore its published manifest to resume.
- For invalid content, check the file and error in the terminal. The previous database content and seed stay available. A corrected save triggers another scan.
- If Docker or Supabase is unavailable, start it again. The watcher retries every five seconds. If the database succeeds but the seed is locked, unlock the file for the next retry.

## Preview and publish locally

Run from the repository root. Preview works without Docker.

```powershell
python -X utf8 backend/content/import_process.py backend/content/study-permit/process.json --preview
```

With Docker and a fully migrated local Supabase running, rebuild the snapshot and apply the same SQL to the local database.

```powershell
python -X utf8 backend/content/import_process.py backend/content/study-permit/process.json --output backend/supabase/seed.sql --apply-local
python -B -m unittest discover -s backend/content -v
```

Use only `--output` to regenerate the file offline. The project seed contains all published guides. Other SQL paths export the specified guide only. Use only `--apply-local` to update the specified guide in the running database. A failed database import rolls back the transaction. When both flags are given manually the snapshot is written before the import. Drafts support preview only.

## Import tests

Run the Python unit tests from the repository root with `python -B -m unittest discover -s backend/content -v`.
To include the integration test, start local Supabase with the current migrations and run this in PowerShell.

```powershell
$env:RUN_LOCAL_SUPABASE_TESTS = '1'
python -B -m unittest discover -s backend/content -v
```

In Linux CI, set `RUN_LOCAL_SUPABASE_TESTS=1` for the same test command after starting the local stack. The integration test uses the local importer and a transaction that rolls back its temporary guide, account and progress. It checks catalog IDs, checklist and role links, enrollment, and step and document progress, including timestamps and the validity date, after identical and edited Markdown imports.

## Content rules

- Keep process codes, step slugs and document slugs stable. Step IDs depend on the process and slug. Document slugs identify shared documents across procedures. Use identical shared descriptions for the same slug. Repeated definitions in one guide must agree.
- Set `target` to `ALL`, `EU` or `NON_EU`. The optional `country` is a two-letter code from `drzave`. The current guide applies to NON_EU without a country restriction.
- Give each step a positive unique order, a title, a summary, a Markdown file per guide language and official source links. The current guide has Serbian Latin instructions and a trilingual process title and summary.
- Start each short topic with `## type | Localized title`. Use one plain-text `- ` bullet per line. Aim for a few short bullets that cover the action and any condition that changes it. Put document requirements and source links in their existing manifest fields.
- Use `actions`, `eligibility`, `location`, `deadline`, `fees`, `warning` and `result` as needed, in reading order. Keep the summary in `process.json` focused on the user's next action.
- Archived long guides are in each procedure's `details/` folder. Only the short files referenced by `process.json` are published. Use the archived guides as reference material when preparing a future detailed view.
- List the document slugs users should prepare in `checklist`, in display order. Include conditional items. Results such as the permit card stay off the list.
- Assign one or more roles per document at each step. Downloads need an HTTPS URL. Conditional requirements need a localized `condition`. Exact requirements and conditions are stored on the step because the relationship has only a boolean flag.

## Database mapping

| Input | Destination |
| --- | --- |
| Process metadata | `postopki.koda`, `naziv`, `opis`, `vrstni_red`, `ciljna_skupina`, `drzava_koda`, `aktiven` |
| Step and Markdown text | `koraki.naziv`, `vrstni_red`, `ciljna_skupina`, `podroben_opis` and the language entries of `opis` for older clients |
| Step slug, summary, required flag, sources, document conditions and guide sections | `koraki.opis._meta` |
| Shared document details and form URL | `dokumenti.naziv`, `kratek_opis`, `podroben_opis`, `pristojna_ustanova`, `obrazec_url` |
| Document membership and checklist position | `postopek_dokumenti`, nullable `polozaj_na_seznamu` |
| Roles and required flag | One `korak_dokumenti` row per role, with `obvezen` true only for required items |

The importer reuses earlier document IDs by slug and preserves existing translations and completion links. It refreshes roles for managed steps only. Unknown steps or linked documents stop the import to protect saved progress. This includes a database already populated with the old ten-step demo. Review those records separately before replacing them. Do not reset a database containing user data.

## Step sections for the frontend

Apply [the step migration](../supabase/migrations/20261223000000_step_details.sql) before running the updated importer. Keep editing the summary in `process.json` and instructions in the existing Markdown file for each language. The importer writes the same cleaned Markdown to both fields and retains translations omitted from an update.

Guests and signed-in users can read both fields on published steps. A shortened example of one row from `GET /rest/v1/koraki?select=opis,podroben_opis` follows.

```json
{
  "opis": {
    "_meta": { "summary": { "sr": "Popuni obrazac 11/1." } },
    "sr": "## Uputstvo\n\n- Označi IZDAJO i potpiši obrazac."
  },
  "podroben_opis": {
    "sr": "## Uputstvo\n\n- Označi IZDAJO i potpiši obrazac."
  }
}
```

For instructions, try `podroben_opis[language]` and then `opis[language]` before trying other languages in order (`sl`, `en`, `sr`). Skip blank values. If no Markdown exists, use the available legacy sections. Display the requested translation of `opis._meta.summary` when available. Otherwise prefer a summary in the language of the instructions. On older databases select the whole step row so a missing column does not break the request.

Each ordered section at `opis._meta.sections[language]` provides a localized title, type and list of plain-text items. The example below shows the source and an excerpt of `opis`.

```md
## actions | Šta treba da uradiš?

- Popuni obrazac 11/1, označi IZDAJO i potpiši ga.
- Pripremi priloge iz checkliste, uključujući dokaz o studiranju.
```

```json
{
  "_meta": {
    "sections": {
      "sr": [
        {
          "type": "actions",
          "title": "Šta treba da uradiš?",
          "items": [
            "Popuni obrazac 11/1, označi IZDAJO i potpiši ga.",
            "Pripremi priloge iz checkliste, uključujući dokaz o studiranju."
          ],
          "markdown": "- Popuni obrazac 11/1, označi IZDAJO i potpiši ga.\n- Pripremi priloge iz checkliste, uključujući dokaz o studiranju."
        }
      ]
    }
  }
}
```

Use the language of the resolved instructions for sections and the language notice. Render sections in order with headings and lists. For a legacy section without `items`, render its `markdown`. If sections are incomplete or the instructions differ from `opis[language]`, render the resolved Markdown directly so older sections cannot hide newer instructions.

## Verification

Run the import twice. Expect six steps for the study permit and four for the tax number guide. Every short step should have ordered sections with nonempty `items`. For the study permit, expect ten distinct documents, nine checklist positions and eleven step-role links. The application form has two roles. The card has only the result role. Inspect both guides in the Supabase SQL editor.

```sql
select p.koda, k.vrstni_red, k.naziv->>'sr' as title,
       jsonb_array_length(k.opis#>'{_meta,sections,sr}') as sections,
       k.opis#>'{_meta,sections,sr,0,items}' as first_section_items
from public.postopki p
join public.koraki k on k.postopek_id = p.id
where p.koda in ('prvo_dovoljenje', 'davcna_stevilka')
order by p.koda, k.vrstni_red;
```

## Official source review

Reviewed on 2026-12-12. The attached PDF and the linked Infotujci form match on the visible form number, numbered fields, relevant footnotes and attachment requirements. The online PDF was accessible for text inspection. A direct download from the development host returned HTTP 403, so exact file identity is unverified.

- The Infotujci overview lists proof of insurance with the attachments. Page 3 of form 11/1 explains that the administrative unit checks Slovenian compulsory coverage itself when declared. The guide reflects that condition and also includes the form's photo-reference and certified-passport-copy alternatives. [Infotujci overview](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/) · [Form 11/1](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)
- The guide uses articles 33, 34 and 44 to distinguish general permit conditions, submission and the conditional certificate issued after a timely filing. The Infotujci overview describes the usual one-year period. Article 44(9) provides a longer period for certain mobility cases. Permit duration and the specific mobility route are outside this first submission step. [ZTuj-2](https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761) · [Official Gazette, article 44](https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=21)
- The archived guide records the confirmed domestic and consular tariff amounts. A universal total, payment method, appointment lead time and document translation or legalization requirements by country are unverified. The short guide directs applicants to the office handling their case. [Fee schedule](https://www.gov.si/assets/ministrstva/MNZJU/MJU/ZUP/Taksna-tarifa-priloga-Zakona-o-upravnih-taksah-v2.pdf) · [Administrative units](https://www.gov.si/drzavna-uprava/upravne-enote/) · [Slovenian missions abroad](https://www.gov.si/predstavnistva/)
