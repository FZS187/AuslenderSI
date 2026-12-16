# Administrative content

Edit [process.json](study-permit/process.json) and the Markdown guides it references. Python validates the content and generates [the local Supabase seed](../supabase/seed.sql) for fresh databases.

## Automatically sync saved guides

Start Docker Desktop and [local Supabase](../README.md) with the current migrations. From the repository root, run the watcher once per editing session in a dedicated PowerShell terminal.

```powershell
python -B -X utf8 backend/content/watch_content.py
```

Wait for `Up to date`. The watcher imports all published guides on startup, including edits made while it was stopped. Save a referenced Markdown file or a `process.json` anywhere under `backend/content/`. After two matching scans one second apart, the watcher validates the catalog and imports changed guides in one transaction into `supabase_db_backend`. It then atomically replaces the seed with all published guides. Refresh the browser to see the change. Press Ctrl+C to stop.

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
- Start each topic with `##` at the beginning of a line. Use `###` for headings within that topic. Keep the summary in `process.json` focused on the user's next action.
- List the document slugs users should prepare in `checklist`, in display order. Include conditional items. Results such as the permit card stay off the list.
- Assign one or more roles per document at each step. Downloads need an HTTPS URL. Conditional requirements need a localized `condition`. Exact requirements and conditions are stored on the step because the relationship has only a boolean flag.

## Database mapping

| Input | Destination |
| --- | --- |
| Process metadata | `postopki.koda`, `naziv`, `opis`, `vrstni_red`, `ciljna_skupina`, `drzava_koda`, `aktiven` |
| Step and Markdown text | `koraki.naziv`, `vrstni_red`, `ciljna_skupina`, language entries of `opis` |
| Step slug, summary, required flag, sources, document conditions and guide sections | `koraki.opis._meta` |
| Shared document details and form URL | `dokumenti.naziv`, `kratek_opis`, `podroben_opis`, `pristojna_ustanova`, `obrazec_url` |
| Document membership and checklist position | `postopek_dokumenti`, nullable `polozaj_na_seznamu` |
| Roles and required flag | One `korak_dokumenti` row per role, with `obvezen` true only for required items |

The importer reuses earlier document IDs by slug and preserves existing translations and completion links. It refreshes roles for managed steps only. Unknown steps or linked documents stop the import to protect saved progress. This includes a database already populated with the old ten-step demo. Review those records separately before replacing them. Do not reset a database containing user data.

## Step sections for the frontend

Read `koraki.opis` from Supabase as usual. The ordered entries at `opis._meta.sections[language]` each provide a title and a Markdown body. This excerpt shows one topic from the submission step.

```json
{
  "_meta": {
    "sections": {
      "sr": [
        {
          "title": "Kako se popunjava obrazac?",
          "markdown": "### 1. Označi vrstu zahteva i dodaj fotografiju\n\nOznači **IZDAJO**."
        }
      ]
    }
  }
}
```

Choose the available language for the guide and use that same key for the sections and the full text. Use each `title` as an expandable label and render its `markdown` as Markdown. An introductory block before the first heading appears first with a localized introduction title. If the sections are absent or empty, render the full `opis[language]` as Markdown. The full guide is stored for every imported language, including guides without section headings. Show a language fallback notice separately from the Markdown if the selected language is unavailable.

## Verification

Run the import twice. Expect six steps with 18 Serbian sections in total, ten distinct documents, nine checklist positions and eleven step-role links. The application form has two roles. The card has only the result role. Inspect the guide in the Supabase SQL editor.

```sql
select k.vrstni_red, k.naziv->>'sr' as title, length(k.opis->>'sr') as characters,
       jsonb_array_length(k.opis#>'{_meta,sections,sr}') as sections,
       count(distinct kd.dokument_id) as documents, count(kd.vloga) as roles,
       count(distinct pd.polozaj_na_seznamu) as checklist_items
from public.postopki p
join public.koraki k on k.postopek_id = p.id
left join public.korak_dokumenti kd on kd.korak_id = k.id
left join public.postopek_dokumenti pd on pd.postopek_id = p.id and pd.dokument_id = kd.dokument_id
where p.koda = 'prvo_dovoljenje'
group by k.id
order by k.vrstni_red;
```

## Official source review

Reviewed on 2026-12-12. The attached PDF and the linked Infotujci form match on the visible form number, numbered fields, relevant footnotes and attachment requirements. The online PDF was accessible for text inspection. A direct download from the development host returned HTTP 403, so exact file identity is unverified.

- The Infotujci overview lists proof of insurance with the attachments. Page 3 of form 11/1 explains that the administrative unit checks Slovenian compulsory coverage itself when declared. The guide reflects that condition and also includes the form's photo-reference and certified-passport-copy alternatives. [Infotujci overview](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/) · [Form 11/1](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)
- The guide uses articles 33, 34 and 44 to distinguish general permit conditions, submission and the conditional certificate issued after a timely filing. The Infotujci overview describes the usual one-year period. Article 44(9) provides a longer period for certain mobility cases. Permit duration and the specific mobility route are outside this first submission step. [ZTuj-2](https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761) · [Official Gazette, article 44](https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=21)
- The fee section gives the confirmed domestic and consular tariff amounts. A universal total, payment method, appointment lead time and document translation or legalization requirements by country are unverified. The guide directs applicants to the office handling their case. [Fee schedule](https://www.gov.si/assets/ministrstva/MNZJU/MJU/ZUP/Taksna-tarifa-priloga-Zakona-o-upravnih-taksah-v2.pdf) · [Administrative units](https://www.gov.si/drzavna-uprava/upravne-enote/) · [Slovenian missions abroad](https://www.gov.si/predstavnistva/)
