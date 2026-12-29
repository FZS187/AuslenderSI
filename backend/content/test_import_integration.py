# Verifies repeat imports against the migrated local Supabase database.
# Exercises the content pipeline alongside saved progress in a rolled-back transaction.

import json
import os
import tempfile
import unittest
from pathlib import Path
from uuid import uuid4

from import_process import CONTENT, apply_local, prepare_bundle, render_sql


@unittest.skipUnless(os.environ.get("RUN_LOCAL_SUPABASE_TESTS") == "1", "Set RUN_LOCAL_SUPABASE_TESTS=1")
class LocalImportTests(unittest.TestCase):
    def test_reimport_keeps_catalog_ids_links_and_user_progress(self):
        user = uuid4()
        code = f"qa-import-{user.hex}"
        document_slug = f"{code}-form"
        title = {"sr": "Test guide"}
        revised = "Check your updated instructions."
        source = CONTENT / "study-permit" / "process.json"
        manifest = json.loads(source.read_text(encoding="utf-8"))
        step = manifest["steps"][0]
        document = step["documents"][0]
        document["slug"] = document_slug
        step.update(documents=[document], markdown={"sr": "guide.sr.md"})
        manifest.update(code=code, title=title, steps=[step], checklist=[document_slug])

        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory).resolve() / "process.json"
            path.write_text(json.dumps(manifest), encoding="utf-8")
            guide = path.with_name("guide.sr.md")
            guide.write_text("## actions | Instructions\n\n- Check your original instructions.", encoding="utf-8")
            first = render_sql(prepare_bundle(path))
            guide.write_text(f"## actions | Instructions\n\n- {revised}", encoding="utf-8")
            updated = render_sql(prepare_bundle(path))

        fixture = f"""
        insert into auth.users (id, email, raw_user_meta_data)
        values ('{user}', '{code}@auslender.test',
                '{{"puno_ime": "Import integration test", "drzavljanstvo": "RS"}}');

        create temporary view fixture_process as
        select id from public.postopki where koda = '{code}';

        create temporary view fixture_steps as
        select * from public.koraki where postopek_id in (select id from fixture_process);

        -- A later Serbian-only import must retain existing translations.
        update public.koraki
        set podroben_opis = podroben_opis || '{{"en": "Keep this translation"}}'::jsonb,
            opis = jsonb_set(jsonb_set(opis, '{{_meta,summary,en}}', '"Keep this summary"'),
                             '{{_meta,sections,en}}', '[{{"title": "Keep this section"}}]')
        where id in (select id from fixture_steps);

        create temporary view fixture_documents as
        select id from public.dokumenti where podroben_opis#>>'{{_meta,slug}}' = '{document_slug}';

        insert into public.uporabnik_postopki (uporabnik_id, postopek_id)
        select '{user}', id from fixture_process;

        insert into public.uporabnik_koraki (uporabnik_id, korak_id, opravljeno)
        select '{user}', id, true from fixture_steps;

        insert into public.uporabnik_dokumenti (uporabnik_id, dokument_id, pripravljeno, vazi_do)
        select '{user}', id, true, date '2035-01-01' from fixture_documents;

        create temporary view import_state as
        select
            (select array_agg(id order by id) from fixture_process) as process_ids,
            (select array_agg(id order by id) from fixture_steps) as step_ids,
            (select array_agg(id order by id) from fixture_documents) as document_ids,
            (select jsonb_agg(to_jsonb(d) order by d.dokument_id) from public.postopek_dokumenti d
             where d.postopek_id in (select id from fixture_process)) as checklist,
            (select jsonb_agg(to_jsonb(d) order by d.korak_id, d.dokument_id, d.vloga)
             from public.korak_dokumenti d where d.postopek_id in (select id from fixture_process)) as roles,
            (select to_jsonb(p) from public.uporabnik_postopki p where uporabnik_id = '{user}') as enrollment,
            (select to_jsonb(p) from public.uporabnik_koraki p where uporabnik_id = '{user}') as step_progress,
            (select to_jsonb(p) from public.uporabnik_dokumenti p where uporabnik_id = '{user}') as document_progress;

        create temporary table initial_state as select * from import_state;

        do $fixture$
        begin
            if not exists (
                select 1 from initial_state where cardinality(process_ids) = 1
                and cardinality(step_ids) = 1 and cardinality(document_ids) = 1
                and jsonb_array_length(checklist) = 1 and checklist#>>'{{0,polozaj_na_seznamu}}' = '1'
                and jsonb_array_length(roles) = 2 and enrollment is not null
                and step_progress->>'opravljeno' = 'true' and step_progress->>'opravljeno_ob' is not null
                and document_progress->>'pripravljeno' = 'true' and document_progress->>'pripravljeno_ob' is not null
                and document_progress->>'vazi_do' = '2035-01-01'
            ) then
                raise exception 'Integration fixture is missing ids, links or saved progress';
            end if;
        end
        $fixture$;

        create function pg_temp.assert_stable_import(stage text) returns void language plpgsql as $assert$
        begin
            if (select to_jsonb(s) from import_state s) is distinct from
               (select to_jsonb(s) from initial_state s) then
                raise exception '% changed catalog IDs, links or saved progress', stage;
            end if;
        end
        $assert$;
        """

        # apply_local wraps the script in a transaction. The final rollback leaves no fixture behind.
        apply_local(f"""
        {first}
        {fixture}
        {first}
        select pg_temp.assert_stable_import('Identical import');
        {updated}
        select pg_temp.assert_stable_import('Updated Markdown import');
        {updated}
        select pg_temp.assert_stable_import('Repeated updated import');
        do $content$
        begin
            if not exists (select 1 from fixture_steps
                           where strpos(opis->>'sr', '## Instructions') > 0
                           and podroben_opis->>'sr' = opis->>'sr'
                           and podroben_opis->>'en' = 'Keep this translation'
                           and opis#>>'{{_meta,summary,en}}' = 'Keep this summary'
                           and opis#>>'{{_meta,sections,en,0,title}}' = 'Keep this section'
                           and not (podroben_opis ? '_meta')
                           and strpos(opis->>'sr', 'actions |') = 0
                           and opis#>>'{{_meta,sections,sr,0,type}}' = 'actions'
                           and opis#>>'{{_meta,sections,sr,0,items,0}}' = '{revised}') then
                raise exception 'Updated Markdown fallback and structured bullet were not saved';
            end if;
        end
        $content$;
        rollback;
        """)

    def test_two_guides_keep_shared_documents_and_independent_checklists(self):
        namespace = f"qa-multi-import-{uuid4().hex}"
        code_a, code_b = f"{namespace}-a", f"{namespace}-b"
        shared_slug = f"{namespace}-shared"
        slug_a, slug_b = f"{namespace}-private-a", f"{namespace}-private-b"
        original_a = "First guide instructions."
        original_b = "Second guide instructions."
        revised_a = "Updated first guide instructions."

        source = CONTENT / "study-permit" / "process.json"
        manifest = json.loads(source.read_text(encoding="utf-8"))
        step = manifest["steps"][0]
        form, photo = step["documents"][:2]
        shared_a = {**form, "slug": shared_slug}
        shared_b = {**shared_a, "roles": ["potreban"], "requirement": "optional"}
        docs_a = [shared_a, {**photo, "slug": slug_a}]
        docs_b = [shared_b, {**photo, "slug": slug_b}]

        with tempfile.TemporaryDirectory() as directory:
            def guide_sql(code, documents, checklist, instructions):
                folder = Path(directory).resolve() / code
                folder.mkdir(exist_ok=True)
                guide_step = {**step, "documents": documents, "markdown": {"sr": "guide.sr.md"}}
                guide = {**manifest, "code": code, "steps": [guide_step], "checklist": checklist}
                path = folder / "process.json"
                path.write_text(json.dumps(guide), encoding="utf-8")
                path.with_name("guide.sr.md").write_text(
                    f"## actions | Instructions\n\n- {instructions}\n", encoding="utf-8"
                )
                return render_sql(prepare_bundle(path))

            first_a = guide_sql(code_a, docs_a, [shared_slug, slug_a], original_a)
            first_b = guide_sql(code_b, docs_b, [slug_b, shared_slug], original_b)
            updated_a = guide_sql(code_a, docs_a, [slug_a, shared_slug], revised_a)

        # Keep both fixtures and every import inside one transaction that is rolled back.
        apply_local(f"""
        {first_a}
        {first_b}

        create temporary view fixture_documents as
        select id, podroben_opis#>>'{{_meta,slug}}' as slug
        from public.dokumenti
        where podroben_opis#>>'{{_meta,slug}}' in ('{shared_slug}', '{slug_a}', '{slug_b}');

        create temporary view fixture_catalog as
        select p.koda, p.id as process_id, k.id as step_id,
            k.opis#>>'{{_meta,summary,sr}}' as summary,
            k.podroben_opis->>'sr' as details,
            array(select d.dokument_id from public.postopek_dokumenti d
                  where d.postopek_id = p.id order by d.polozaj_na_seznamu) as checklist,
            (select jsonb_agg(to_jsonb(r) order by r.dokument_id, r.vloga)
             from public.korak_dokumenti r where r.korak_id = k.id) as roles
        from public.postopki p join public.koraki k on k.postopek_id = p.id
        where p.koda in ('{code_a}', '{code_b}');

        do $fixture$
        declare
            shared_id uuid := (select id from fixture_documents where slug = '{shared_slug}');
            private_a uuid := (select id from fixture_documents where slug = '{slug_a}');
            private_b uuid := (select id from fixture_documents where slug = '{slug_b}');
        begin
            if (select count(*) from fixture_catalog) <> 2 or
               (select count(*) from fixture_documents) <> 3 or
               (select checklist from fixture_catalog where koda = '{code_a}')
                   is distinct from array[shared_id, private_a] or
               (select checklist from fixture_catalog where koda = '{code_b}')
                   is distinct from array[private_b, shared_id] then
                raise exception 'Initial imports did not share one document with independent checklist order';
            end if;

            if (select jsonb_object_agg(c.koda || ':' || r.vloga, r.obvezen)
                from public.korak_dokumenti r join fixture_catalog c on c.step_id = r.korak_id
                where r.dokument_id = shared_id) is distinct from jsonb_build_object(
                    '{code_a}:potreban', true, '{code_a}:za_preuzimanje', true, '{code_b}:potreban', false
                ) then
                raise exception 'Shared document roles were not stored per step';
            end if;

            if (select details from fixture_catalog where koda = '{code_a}')
                   is distinct from E'## Instructions\\n\\n- {original_a}' or
               (select details from fixture_catalog where koda = '{code_b}')
                   is distinct from E'## Instructions\\n\\n- {original_b}' then
                raise exception 'Initial guide details were not imported';
            end if;
        end
        $fixture$;

        create temporary table expected_catalog as select * from fixture_catalog;

        create function pg_temp.assert_multi_guide_catalog(stage text) returns void language plpgsql as $assert$
        begin
            if (select count(*) from fixture_documents) <> 3 or exists (
                select 1 from expected_catalog expected full join fixture_catalog actual using (koda)
                where to_jsonb(actual) is distinct from to_jsonb(expected)
            ) then
                raise exception '% changed document count, catalog IDs, checklists, roles or details', stage;
            end if;
        end
        $assert$;

        {first_a}
        {first_b}
        select pg_temp.assert_multi_guide_catalog('Repeated import of both guides');

        update expected_catalog
        set checklist = array[checklist[2], checklist[1]], details = E'## Instructions\\n\\n- {revised_a}'
        where koda = '{code_a}';
        {updated_a}
        select pg_temp.assert_multi_guide_catalog('Edited first guide');
        {updated_a}
        select pg_temp.assert_multi_guide_catalog('Repeated edit of first guide');
        rollback;
        """)
