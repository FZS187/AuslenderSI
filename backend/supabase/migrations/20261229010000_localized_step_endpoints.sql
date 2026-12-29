-- Add read-only SECURITY INVOKER RPCs for localized guide overview and single-step details.
-- Preserves RLS visibility rules for anon and authenticated callers.

create function public.get_process_step_overview(
    procedure_id uuid,
    target_group text default null,
    requested_language text default 'sr'
)
returns table (
    id uuid,
    slug text,
    vrstni_red integer,
    obvezen boolean,
    naziv text,
    povzetek text,
    jezik text
)
language sql stable security invoker
set search_path = ''
as $$
    with params as (
        select
            upper(btrim(target_group)) as norm_group,
            case
                when split_part(lower(btrim(coalesce(requested_language, ''))), '-', 1)
                    in ('', 'bs', 'hr', 'cnr', 'mk')
                    then 'sr'
                else split_part(lower(btrim(requested_language)), '-', 1)
            end as req_lang
    ),
    lang_order as (
        select
            params.norm_group,
            params.req_lang,
            array[params.req_lang, 'sl', 'en', 'sr'] as fallback_order
        from params
    )
    select
        k.id,
        coalesce(
            case when jsonb_typeof(meta.val -> 'slug') = 'string' then meta.val ->> 'slug' end,
            ''
        ) as slug,
        k.vrstni_red,
        case
            when jsonb_typeof(meta.val -> 'required') = 'boolean'
                then (meta.val ->> 'required')::boolean
            else null
        end as obvezen,
        coalesce(
            case when jsonb_typeof(k.naziv) = 'string' then k.naziv #>> '{}' end,
            (
                select k.naziv ->> u.code
                from unnest(l.fallback_order) with ordinality as u(code, ord)
                where jsonb_typeof(k.naziv -> u.code) = 'string'
                  and (k.naziv ->> u.code) ~ '[^[:space:]]'
                order by u.ord
                limit 1
            ),
            ''
        ) as naziv,
        coalesce(
            case
                when jsonb_typeof(meta.val -> 'summary') = 'string'
                    then meta.val ->> 'summary'
                when jsonb_typeof(meta.val #> array['summary', l.req_lang]) = 'string'
                    and (meta.val #>> array['summary', l.req_lang]) ~ '[^[:space:]]'
                    then meta.val #>> array['summary', l.req_lang]
            end,
            (
                select meta.val #>> array['summary', u.code]
                from unnest(array[res.lang, 'sl', 'en', 'sr']) with ordinality as u(code, ord)
                where jsonb_typeof(meta.val #> array['summary', u.code]) = 'string'
                  and (meta.val #>> array['summary', u.code]) ~ '[^[:space:]]'
                order by u.ord
                limit 1
            ),
            ''
        ) as povzetek,
        res.lang as jezik
    from public.koraki as k
    cross join lang_order as l
    cross join lateral (
        select case
            when jsonb_typeof(k.opis -> '_meta') = 'object' then k.opis -> '_meta'
            else '{}'::jsonb
        end as val
    ) as meta
    left join lateral (
        select picked.text, picked.code
        from (
            select 0 as priority, 0 as lang_ord, 0 as src_ord,
                   k.podroben_opis #>> '{}' as text, l.req_lang as code
            where jsonb_typeof(k.podroben_opis) = 'string'

            union all

            select 1 as priority, u.ord as lang_ord, s.src_ord,
                   s.doc ->> u.code as text, u.code
            from unnest(l.fallback_order) with ordinality as u(code, ord)
            cross join lateral (
                values (1, k.podroben_opis), (2, k.opis)
            ) as s(src_ord, doc)
            where jsonb_typeof(s.doc -> u.code) = 'string'
              and (s.doc ->> u.code) ~ '[^[:space:]]'

            union all

            select 2 as priority, 0 as lang_ord, 0 as src_ord,
                   k.opis #>> '{}' as text, l.req_lang as code
            where jsonb_typeof(k.opis) = 'string'
        ) as picked
        order by picked.priority, picked.lang_ord, picked.src_ord
        limit 1
    ) as desc_pick on true
    left join lateral (
        select u.code
        from unnest(l.fallback_order) with ordinality as u(code, ord)
        where jsonb_typeof(meta.val #> array['sections', u.code]) = 'array'
          and jsonb_array_length(meta.val #> array['sections', u.code]) > 0
        order by u.ord
        limit 1
    ) as sec_lang on true
    cross join lateral (
        select case
            when coalesce(desc_pick.text, '') <> '' then desc_pick.code
            when sec_lang.code is not null then sec_lang.code
            else l.req_lang
        end as lang
    ) as res
    where k.postopek_id = procedure_id
      and (k.ciljna_skupina = 'ALL' or k.ciljna_skupina = l.norm_group)
    order by k.vrstni_red asc, k.id asc;
$$;

create function public.get_process_step_detail(
    procedure_id uuid,
    step_id uuid,
    target_group text default null,
    requested_language text default 'sr'
)
returns table (
    id uuid,
    podroben_opis text,
    sekcije jsonb,
    viri jsonb,
    dokumenti jsonb,
    jezik text
)
language sql stable security invoker
set search_path = ''
as $$
    with params as (
        select
            upper(btrim(target_group)) as norm_group,
            case
                when split_part(lower(btrim(coalesce(requested_language, ''))), '-', 1)
                    in ('', 'bs', 'hr', 'cnr', 'mk')
                    then 'sr'
                else split_part(lower(btrim(requested_language)), '-', 1)
            end as req_lang
    ),
    lang_order as (
        select
            params.norm_group,
            params.req_lang,
            array[params.req_lang, 'sl', 'en', 'sr'] as fallback_order
        from params
    )
    select
        k.id,
        coalesce(desc_pick.text, '') as podroben_opis,
        case
            when (
                coalesce(desc_pick.text, '') = ''
                or (
                    jsonb_typeof(k.opis) = 'object'
                    and jsonb_typeof(k.opis -> res.lang) = 'string'
                    and desc_pick.text = k.opis ->> res.lang
                )
            )
            and jsonb_typeof(meta.val #> array['sections', res.lang]) = 'array'
            and jsonb_array_length(meta.val #> array['sections', res.lang]) > 0
                then coalesce((
                    select case
                        when count(entry.validated) = jsonb_array_length(meta.val #> array['sections', res.lang])
                            then jsonb_agg(entry.validated order by entry.ord)
                        else '[]'::jsonb
                    end
                    from (
                        select
                            s.ord,
                            case
                                when jsonb_typeof(s.val) = 'object'
                                    and jsonb_typeof(s.val -> 'title') = 'string'
                                    and (s.val ->> 'title') ~ '[^[:space:]]'
                                    and jsonb_typeof(s.val -> 'items') = 'array'
                                    and jsonb_array_length(s.val -> 'items') > 0
                                    and not exists (
                                        select 1
                                        from jsonb_array_elements(s.val -> 'items') as it(v)
                                        where jsonb_typeof(it.v) <> 'string'
                                           or (it.v #>> '{}') !~ '[^[:space:]]'
                                    )
                                    then jsonb_build_object(
                                        'title', s.val ->> 'title',
                                        'items', s.val -> 'items'
                                    )
                                when jsonb_typeof(s.val) = 'object'
                                    and jsonb_typeof(s.val -> 'title') = 'string'
                                    and (s.val ->> 'title') ~ '[^[:space:]]'
                                    and jsonb_typeof(s.val -> 'markdown') = 'string'
                                    and (s.val ->> 'markdown') ~ '[^[:space:]]'
                                    then jsonb_build_object(
                                        'title', s.val ->> 'title',
                                        'markdown', s.val ->> 'markdown'
                                    )
                                else null
                            end as validated
                        from jsonb_array_elements(meta.val #> array['sections', res.lang])
                            with ordinality as s(val, ord)
                    ) as entry
                ), '[]'::jsonb)
            else '[]'::jsonb
        end as sekcije,
        case
            when jsonb_typeof(meta.val -> 'sources') = 'array'
                then coalesce((
                    select jsonb_agg(
                        jsonb_build_object(
                            'title', case
                                when s.val -> 'title' is not null
                                    and jsonb_typeof(s.val -> 'title') <> 'null'
                                    then s.val ->> 'title'
                                else s.val ->> 'url'
                            end,
                            'url', s.val ->> 'url'
                        )
                        order by s.ord
                    )
                    from jsonb_array_elements(meta.val -> 'sources')
                        with ordinality as s(val, ord)
                    where jsonb_typeof(s.val) = 'object'
                      and jsonb_typeof(s.val -> 'url') = 'string'
                      and left(s.val ->> 'url', 8) = 'https://'
                ), '[]'::jsonb)
            else '[]'::jsonb
        end as viri,
        case
            when jsonb_typeof(meta.val -> 'documents') = 'array'
                then coalesce((
                    select jsonb_agg(
                        jsonb_build_object(
                            'slug', d.val ->> 'slug',
                            'requirement', d.val ->> 'requirement',
                            'condition', coalesce(
                                case
                                    when jsonb_typeof(d.val -> 'condition') = 'string'
                                        then d.val ->> 'condition'
                                end,
                                (
                                    select d.val #>> array['condition', u.code]
                                    from unnest(l.fallback_order) with ordinality as u(code, ord)
                                    where jsonb_typeof(d.val #> array['condition', u.code]) = 'string'
                                      and (d.val #>> array['condition', u.code]) ~ '[^[:space:]]'
                                    order by u.ord
                                    limit 1
                                ),
                                ''
                            )
                        )
                        order by d.ord
                    )
                    from jsonb_array_elements(meta.val -> 'documents')
                        with ordinality as d(val, ord)
                    where jsonb_typeof(d.val) = 'object'
                      and jsonb_typeof(d.val -> 'slug') = 'string'
                      and jsonb_typeof(d.val -> 'requirement') = 'string'
                ), '[]'::jsonb)
            else '[]'::jsonb
        end as dokumenti,
        res.lang as jezik
    from public.koraki as k
    cross join lang_order as l
    cross join lateral (
        select case
            when jsonb_typeof(k.opis -> '_meta') = 'object' then k.opis -> '_meta'
            else '{}'::jsonb
        end as val
    ) as meta
    left join lateral (
        select picked.text, picked.code
        from (
            select 0 as priority, 0 as lang_ord, 0 as src_ord,
                   k.podroben_opis #>> '{}' as text, l.req_lang as code
            where jsonb_typeof(k.podroben_opis) = 'string'

            union all

            select 1 as priority, u.ord as lang_ord, s.src_ord,
                   s.doc ->> u.code as text, u.code
            from unnest(l.fallback_order) with ordinality as u(code, ord)
            cross join lateral (
                values (1, k.podroben_opis), (2, k.opis)
            ) as s(src_ord, doc)
            where jsonb_typeof(s.doc -> u.code) = 'string'
              and (s.doc ->> u.code) ~ '[^[:space:]]'

            union all

            select 2 as priority, 0 as lang_ord, 0 as src_ord,
                   k.opis #>> '{}' as text, l.req_lang as code
            where jsonb_typeof(k.opis) = 'string'
        ) as picked
        order by picked.priority, picked.lang_ord, picked.src_ord
        limit 1
    ) as desc_pick on true
    left join lateral (
        select u.code
        from unnest(l.fallback_order) with ordinality as u(code, ord)
        where jsonb_typeof(meta.val #> array['sections', u.code]) = 'array'
          and jsonb_array_length(meta.val #> array['sections', u.code]) > 0
        order by u.ord
        limit 1
    ) as sec_lang on true
    cross join lateral (
        select case
            when coalesce(desc_pick.text, '') <> '' then desc_pick.code
            when sec_lang.code is not null then sec_lang.code
            else l.req_lang
        end as lang
    ) as res
    where k.postopek_id = procedure_id
      and k.id = step_id
      and (k.ciljna_skupina = 'ALL' or k.ciljna_skupina = l.norm_group);
$$;

revoke all on function public.get_process_step_overview(uuid, text, text) from public;
grant execute on function public.get_process_step_overview(uuid, text, text) to anon, authenticated;

revoke all on function public.get_process_step_detail(uuid, uuid, text, text) from public;
grant execute on function public.get_process_step_detail(uuid, uuid, text, text) to anon, authenticated;
