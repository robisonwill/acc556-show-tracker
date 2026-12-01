-- Review before applying: shared household uses America/Denver calendar dates.
-- Changes only the date default and existing INSERT policy's date comparison.
-- Existing row access, rating validation and no-notes restriction stay the same.
begin;

alter table public.episode_progress
  alter column watched_on set default
    ((current_timestamp at time zone 'America/Denver')::date);

alter policy phase4_demo_mark_watched on public.episode_progress
  with check (
    watched_on = (current_timestamp at time zone 'America/Denver')::date
    and notes is null
    and (our_rating is null or our_rating between 0 and 10)
  );

commit;
