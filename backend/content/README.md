# Administrative content

The first bundle covers the first Slovenian temporary residence permit for studies. It follows the six stages published by Infotujci, from filing the application to registering a temporary address. The guides and document descriptions are in Serbian Latin. The process title and summary also have Slovenian and English versions.

## Preview the order in Python

From the repository root in PowerShell, run the validator with `--preview` to print the numbered steps, linked documents, roles and requirements. This command works without a database.

```powershell
python backend/content/import_process.py backend/content/study-permit/process.json --preview
```

## Import into local Supabase

Start Docker Desktop and follow the repository's [local Supabase setup](../../README.md#kako-zagnati-projekt-lokalno). From the repository root in PowerShell, generate the SQL and apply it to the local `supabase_db_backend` container.

```powershell
$catalogSql = Join-Path $env:TEMP 'auslender-study-permit.sql'
python backend/content/import_process.py backend/content/study-permit/process.json --output $catalogSql
if ($LASTEXITCODE -ne 0) { throw 'Content validation failed.' }
docker cp $catalogSql supabase_db_backend:/tmp/auslender-study-permit.sql
if ($LASTEXITCODE -ne 0) { throw 'Could not copy the catalog SQL to local Supabase.' }
docker exec supabase_db_backend psql -X -U postgres -d postgres -v ON_ERROR_STOP=1 -f /tmp/auslender-study-permit.sql
```

Omit `--output` to validate the bundle on its own. This uses the Python standard library. The import updates the seeded `prvo_dovoljenje` row by `postopki.koda`. Do not reset the local database to apply content edits. Run the same import command again.

To inspect the stored data, open the Supabase SQL Editor and run this query. The document counts for this bundle should be 8, 0, 0, 0, 1 and 1.

```sql
select k.vrstni_red, k.naziv->>'sr' as title, count(d.id) as documents
from public.postopki p
join public.koraki k on k.postopek_id = p.id
left join public.dokumenti d on d.postopek_id = p.id and d.korak_id = k.id
where p.koda = 'prvo_dovoljenje'
group by k.id
order by k.vrstni_red;
```

## Add content

1. Copy the example bundle to its own directory for a new process. Assign a unique process code and an order.
2. Use the stages defined by the official procedure to determine the number and order of steps. Give each step its own slug, title, summary and Markdown path for each guide language. Place the Markdown files inside the bundle directory.
3. Add official sources to the step. Give each related document a stable slug. List its roles and set its requirement to `required`, `conditional` or `optional`. Provide a condition when the requirement is conditional. Give a download URL to documents with the `za_preuzimanje` role.
4. Keep a draft in the content directory while reviewing it. Set `status` to `published`, then validate and import. Reload the catalog to check the new entry.

Keep published step and document slugs stable because they determine database IDs. Updating an existing bundle edits its managed rows in place. Removing an entry from a manifest leaves its database row in place, together with any user references.

## Active schema and data flow

The [ER model](../../dokumentacija/podatkovni-model.md) and [standalone schema](../schema-supabase-auth.sql) describe a many-to-many catalog. The [active migration](../supabase/migrations/20261119000000_initial_schema.sql) assigns a step to one process and a document to at most one step. The import uses only the active tables and maps structured data as follows.

| Content | Database destination |
| --- | --- |
| Process code, title, summary and order | `postopki.koda`, `naziv`, language entries of `opis`, `vrstni_red` |
| Process audience and publication status | `postopki.opis._meta` |
| Step title, order, audience and Markdown | `koraki.naziv`, `vrstni_red`, `ciljna_skupina`, language entries of `opis` |
| Step slug, short summary, mandatory flag and official sources | `koraki.opis._meta` |
| Document title, summary, details, issuing institution and download | `dokumenti.naziv`, `kratek_opis`, language entries of `podroben_opis`, `pristojna_ustanova`, `obrazec_url` |
| Document slug, type, roles, requirement, condition and display order | `dokumenti.podroben_opis._meta` |
| Document audience | `dokumenti.ciljna_skupina`, inherited from the process |
| Relations | `koraki.postopek_id` and `dokumenti.(postopek_id, korak_id)` |

JSON and Markdown feed the validator, which produces one transactional SQL import. A process code resolves its existing database ID. Step and document IDs are derived from stable content keys. The SQL upserts keep IDs and user references and fail on conflicting step positions or duplicate document URLs at the same step. One document row can carry several roles at its step. Reusing the same row at multiple steps would require a relationship table and an agreed schema change.

Published catalog entries have `_meta.status` set to `published`. The public database policies permit direct reads of catalog rows, so draft bundles stay outside the database. The legacy seed contains two other process descriptions without publication metadata. They remain available to existing database consumers.

## Verification

Run the Python preview to check the guide order and document roles. Apply the same import twice and run the inspection query after each import. Expect the same six rows, stable IDs for existing content and document counts of 8, 0, 0, 0, 1 and 1. In the first step, confirm that health insurance evidence and additional evidence are conditional. The card in step 5 has the `dobijate` role.

## Official source review

Reviewed on 2026-12-12. The attached PDF and the linked Infotujci form match on the visible form number, numbered fields, relevant footnotes and attachment requirements. The online PDF was accessible for text inspection. A direct download from the development host returned HTTP 403, so exact file identity is unverified.

- The Infotujci overview lists proof of insurance with the attachments. Page 3 of form 11/1 explains that the administrative unit checks Slovenian compulsory coverage itself when declared. The guide reflects that condition and also includes the form's photo-reference and certified-passport-copy alternatives. [Infotujci overview](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/) · [Form 11/1](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)
- The guide uses articles 33, 34 and 44 to distinguish general permit conditions, submission and the conditional certificate issued after a timely filing. The Infotujci overview describes the usual one-year period. Article 44(9) provides a longer period for certain mobility cases. Permit duration and the specific mobility route are outside this first submission step. [ZTuj-2](https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761) · [Official Gazette, article 44](https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=21)
- The fee section gives the confirmed domestic and consular tariff amounts. A universal total, payment method, appointment lead time and document translation or legalization requirements by country are unverified. The guide directs applicants to the office handling their case. [Fee schedule](https://www.gov.si/assets/ministrstva/MNZJU/MJU/ZUP/Taksna-tarifa-priloga-Zakona-o-upravnih-taksah-v2.pdf) · [Administrative units](https://www.gov.si/drzavna-uprava/upravne-enote/) · [Slovenian missions abroad](https://www.gov.si/predstavnistva/)
