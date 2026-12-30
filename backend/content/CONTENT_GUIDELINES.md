# Administrative content guidelines

Use these rules when researching, writing or reviewing an AuslenderSI procedure. See the [content README](README.md) for the manifest format, validation and publishing workflow.

## Verify the procedure

1. Identify the intended audience and the specific official procedure that applies. Start with the responsible Slovenian authority and record the sources for each step.
2. Read each relevant official form in full, including field labels, instructions, footnotes and attachment lists. Verify deadlines, fees, submission channels and document requirements for the chosen audience.
3. Record conflicting or unverified information in the review notes and keep the guide in draft while an unresolved point affects the user's instructions. Keep raw research notes separate from the reviewed guide.
4. Present the proposed steps, checklist, sources and unresolved questions for review before implementing a new guide. Preserve the distinct steps shown in the official procedure and keep them in the order users follow them.

Use `institutions` in `process.json` to list the institutions that handle the procedure itself. Use existing `ustanove.koda` values in display order, with the main institution first. Keep submission routes in the instructions and record each document's issuer in its existing `authority` field.

## Write each step

| Element | What to write | Serbian Latin example |
| --- | --- | --- |
| Title | A short action that identifies the step | Popuni DR-02 i pripremi priloge |
| Summary | One or two short sentences explaining what the user should do next | Popuni prijavu i pripremi identifikacioni dokument. |
| Instructions | Specific actions, conditions and outcomes grouped by topic | Ako zahtev predaje punomoćnik, pripremi i punomoćje. |
| Document | A recognizable name and practical instructions on where to obtain it | Važeći pasoš |
| Condition | The circumstance under which a document is needed | Priloži ako punomoćnik podnosi prijavu u tvoje ime. |

Address the user directly and use familiar words. Put one action or decision per bullet where practical. Use short sentences and headings that are easy to scan on a phone. Keep the summary focused on the next action and use the instructions to explain how to take it.

Preserve official Slovenian names for institutions, forms and fields. For each relevant form field, use its original label and explain what to enter, where to find the information and when the field applies. Identify fields completed by the authority when the source confirms it.

## Structure the Markdown

Use `## type | Localized title` for each section. Add one or more plain-text `- ` bullets, with each bullet on a single line. Choose the sections relevant to the step and present them in reading order.

| Type | Use | Serbian Latin heading |
| --- | --- | --- |
| `actions` | What the user needs to do | Šta treba da uradiš? |
| `eligibility` | Who the step or procedure applies to | Ko može da podnese zahtev? |
| `location` | Where or how to complete the step | Gde predaješ zahtev? |
| `deadline` | When to act and what starts the deadline | Na koji rok da paziš? |
| `fees` | Verified amounts and when they apply | Koliko košta? |
| `warning` | Exceptions and details that affect the next action | Na šta da obratiš pažnju? |
| `result` | What the user receives or what happens next | Šta dobijaš? |

See the [reusable example](README.md#reusable-example) for the Markdown and its matching manifest.

## Describe documents and translations

- In every guide that asks for identification, always advise non-EU citizens to bring a valid passport. Offer a national identity card as a passport alternative only to EU citizens with a valid national identity card issued by an EU member state, where the authority or bank accepts it. State this distinction in the step summary, instructions and checklist conditions wherever those options appear.
- Verify the accepted documents for each procedure. Keep preparation advice separate from legal requirements. Cite any documented exceptions and never claim that all non-EU identity cards are prohibited without an explicit official source.
- Distinguish required, conditional and optional documents. Give each conditional document a specific condition in the manifest. Include documents users may need to prepare in the checklist and keep items issued as results off it.
- Look for an existing document before adding a slug. Reuse its shared description, issuer and form link consistently. Set the roles, requirement and condition for the current step. Set checklist order for the current procedure.
- Use `sr` for Serbian Latin, `sl` for Slovenian and `en` for English. Match each language in a step's Markdown with a title and summary in that language. Keep facts, requirements and instructions consistent across translations, including descriptions of shared documents.

## Review before publishing

- [ ] Verify the official sources, form fields, footnotes and conditions for the intended audience.
- [ ] Check the order of steps, the distinction between summaries and instructions, and the document checklist.
- [ ] Confirm shared document definitions and keep existing process codes and slugs stable.
- [ ] Preview the draft and check the displayed sections and document roles.
- [ ] After publishing locally, inspect the database records and generated seed. Run the existing importer tests and verify that importing again preserves identifiers and relationships.
