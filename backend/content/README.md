# Administrative content

Edit [process.json](study-permit/process.json) and the Markdown guides it references. Python validates the content and generates [the local Supabase seed](../supabase/seed.sql) for fresh databases.

## Create a procedure

1. Review the sources and agree on the audience, ordered steps and checklist using the [administrative content guidelines](CONTENT_GUIDELINES.md).
2. Create a directory under `backend/content/` with one `process.json` and one Serbian Latin Markdown file per step. Use descriptive filenames such as `prepare-dr-02.sr.md` and start the manifest with `"status": "draft"`.
3. Fill in the manifest, reuse shared document definitions and point each step to its Markdown and official sources. Preview the draft and review the step order, section headings, checklist positions and document roles.
4. Generate and review translations using the single-guide command below. Place only reviewed translations in `translations/`.
5. Set `status` to `published` after review. Sync it with the watcher or import it manually using the commands below. Inspect the resulting records and seed, then run the existing importer tests.

### Manifest fields

Localized fields are nonempty objects with language keys `sr`, `sl` or `en` and nonblank string values. The importer accepts a subset of these languages. For each language listed in a step's `markdown`, provide a corresponding step title and summary.

| Process field | Value |
| --- | --- |
| `code` | Unique, stable catalog identifier |
| `title`, `summary` | Localized catalog title and description |
| `target` | `ALL`, `EU` or `NON_EU` |
| `country` | Optional uppercase two-letter code from `drzave` for a country-specific procedure |
| `status` | `draft` for preview or `published` for import |
| `order` | Positive integer for catalog ordering |
| `institutions` | Ordered list of unique `ustanove.koda` values used to group the entire procedure in the catalog |
| `steps` | Nonempty list of step objects |
| `checklist` | Ordered list of unique document slugs from the steps. Use an empty list when there is nothing to prepare. |

Set `"institutions": ["furs"]` for a FURS procedure. The importer resolves each code against `public.ustanove` and takes the link order from the list. An explicit list replaces the procedure's existing links, including when the list is empty. Older manifests without the field leave existing links intact.

Filter the public catalog by sending `{"drzavljanstvo":"RS","ustanova":"furs"}` to `POST /rest/v1/rpc/katalog_postopkov`. To group the eligible catalog in one request, omit `ustanova` from the body and use this selection on the same endpoint.

```text
id,koda,naziv,postopek_ustanove(vrstni_red,ustanove(koda,naziv))
```

Each result includes a procedure UUID in `id` and localized names under the nested `ustanove.naziv` object. For the tax-number procedure, the nested link is `{"vrstni_red":1,"ustanove":{"koda":"furs","naziv":{"sr":"FURS","sl":"FURS","en":"FURS"}}}`.

| Step field | Value |
| --- | --- |
| `slug` | Stable identifier unique within the procedure |
| `order` | Positive integer unique within the procedure |
| `required` | Boolean indicating whether the step is required |
| `title`, `summary` | Localized action title and short summary |
| `markdown` | Language keys mapped to relative `.md` paths inside the procedure directory |
| `sources` | Nonempty list of objects with a `title` and a unique HTTPS `url` per step |
| `documents` | List of document objects, with each slug listed at most once per step |

| Document field | Value |
| --- | --- |
| `slug` | Stable identifier shared wherever the same document is used |
| `title`, `summary`, `details`, `authority` | Localized name, short description, acquisition instructions and issuer |
| `type` | `obrazac`, `potvrda`, `licni_dokument` or `ostalo` |
| `roles` | One or more unique roles. Use `potreban` for a document to provide, `za_preuzimanje` for a download and `dobijate` for a document received as a result. |
| `requirement` | `required`, `conditional` or `optional` |
| `condition` | Localized explanation required when the requirement is `conditional` |
| `url` | HTTPS form link, required for `za_preuzimanje` |

Codes and slugs use lowercase ASCII letters and digits, with single hyphens or underscores between segments. Keep existing identifiers stable. The importer uses the process code and step slug to derive step IDs. It uses document slugs to reuse shared records.

Copy the same document definition when reusing a slug, including its type, localized text, issuer and URL. Roles, requirements and conditions belong to the step's use of that document. Each procedure sets its own checklist order. Markdown under `details/` can serve as reference material. The importer reads the files explicitly referenced by each step.

## Reusable example

This one-step draft uses existing DR-02 content from the [tax number guide](tax-number/process.json) to show a form download and a conditional document. Save both files in a temporary directory outside `backend/content/` to try the example independently of the published catalog.

```powershell
$examplePath = Join-Path ([System.IO.Path]::GetTempPath()) "auslendersi-guide-$([guid]::NewGuid())"
New-Item -ItemType Directory -Path $examplePath
```

Save the following as `process.json` in that directory.

```json
{
  "code": "example-dr-02",
  "target": "ALL",
  "status": "draft",
  "order": 1,
  "title": { "sr": "Priprema prijave DR-02" },
  "summary": { "sr": "Pripremi obrazac i proveri da li ti je potrebno punomoćje." },
  "checklist": ["tax-number-form-dr-02", "tax-number-power-of-attorney"],
  "steps": [
    {
      "slug": "prepare-dr-02",
      "order": 1,
      "required": true,
      "title": { "sr": "Popuni DR-02" },
      "summary": { "sr": "Pripremi prijavu za upis u poreski registar." },
      "markdown": { "sr": "prepare-dr-02.sr.md" },
      "sources": [
        {
          "title": "eDavki – Navodilo za izpolnjevanje obrazca DR-02",
          "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.n.sl.pdf"
        }
      ],
      "documents": [
        {
          "slug": "tax-number-form-dr-02",
          "title": { "sr": "Obrazac DR-02 – prijava za upis u poreski registar" },
          "summary": { "sr": "Preuzmi zvanični obrazac DR-02, popuni ga i potpiši." },
          "details": { "sr": "Obrazac možeš preuzeti preko eDavki ili dobiti u finansijskoj ispostavi. Pri prvom upisu polje Davčna številka popunjava FURS." },
          "authority": { "sr": "Finančna uprava Republike Slovenije (FURS)" },
          "type": "obrazac",
          "roles": ["potreban", "za_preuzimanje"],
          "requirement": "required",
          "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.i.sl.pdf"
        },
        {
          "slug": "tax-number-power-of-attorney",
          "title": { "sr": "Punomoćje za podnošenje DR-02" },
          "summary": { "sr": "Ovlasti osobu koja predaje prijavu u tvoje ime." },
          "details": { "sr": "U punomoćju navedi koga ovlašćuješ i da ovlašćenje obuhvata podnošenje prijave za dodelu poreskog broja." },
          "authority": { "sr": "Podnosilac prijave" },
          "type": "ostalo",
          "roles": ["potreban"],
          "requirement": "conditional",
          "condition": { "sr": "Priloži ako punomoćnik podnosi prijavu u tvoje ime." }
        }
      ]
    }
  ]
}
```

Save this as `prepare-dr-02.sr.md` in the same directory. Save both files as UTF-8.

```md
## actions | Šta treba da uradiš?

- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.
- Potpiši obrazac.

## warning | Na šta da obratiš pažnju?

- Pri prvom upisu ostavi polje Davčna številka prazno.
- Ako zahtev predaje punomoćnik, pripremi i punomoćje.
```

From the repository root, use the same PowerShell session to preview the draft.

```powershell
python -X utf8 backend/content/import_process.py (Join-Path $examplePath 'process.json') --preview
```

Expect one step, two Serbian sections, the required DR-02 form in checklist position 1 and the conditional power of attorney in position 2.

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

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| A manifest or Markdown validation error | Read the path and error in the terminal. Check the field names, language keys, Markdown filenames, section headings and single-line bullets. Save the correction to trigger another scan. |
| A conflicting shared document | Search for other uses of the slug and align the shared fields. Keep the step requirement and the procedure's checklist position specific to their use. |
| A previously published guide is reported missing | Restore the original code and published manifest before resuming sync. Review deliberate removals separately because existing database records may depend on that guide. |
| The watcher is waiting for Docker or Supabase | Start Docker and the migrated local Supabase stack. The watcher retries every five seconds. |
| The database update succeeds but the seed is locked | Release the lock on the seed file so the watcher can write it on its next retry. |

## Import tests

Run the Python unit tests from the repository root with `python -B -m unittest discover -s backend/content -v`.
To include the integration test, start local Supabase with the current migrations and run this in PowerShell.

```powershell
$env:RUN_LOCAL_SUPABASE_TESTS = '1'
python -B -m unittest discover -s backend/content -v
```

In Linux CI, set `RUN_LOCAL_SUPABASE_TESTS=1` for the same test command after starting the local stack. The integration test uses the local importer and a transaction that rolls back its temporary guide, account and progress. It checks catalog IDs, checklist and role links, enrollment, and step and document progress, including timestamps and the validity date, after identical and edited Markdown imports.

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
