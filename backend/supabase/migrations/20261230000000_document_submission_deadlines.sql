-- A reminder may fire before submission is due, so existing reminders have no inferred deadline.
alter table public.opomniki
    add column rok_oddaje_ob timestamptz,
    add constraint opomniki_rok_oddaje_dokument_check
        check (rok_oddaje_ob is null or dokument_id is not null);

grant insert (rok_oddaje_ob), update (rok_oddaje_ob)
    on table public.opomniki to authenticated;
