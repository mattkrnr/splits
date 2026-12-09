-- Photo workouts: a Fitbod summary screenshot read in the browser when the session never made it
-- to Garmin. Only the date (and length, if found) is saved; the photo itself is never uploaded.
-- WWG Bot counts these toward the weekly workout check.

create table if not exists public.splits_photo_workouts (
  id           bigint generated always as identity primary key,
  user_id      uuid not null default auth.uid() references auth.users(id) on delete cascade,
  workout_date date not null,
  minutes      int check (minutes between 0 and 600),
  created_at   timestamptz not null default now()
);
create index if not exists splits_photo_workouts_user_date on public.splits_photo_workouts (user_id, workout_date);
alter table public.splits_photo_workouts enable row level security;
create policy "splits own rows" on public.splits_photo_workouts for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
