create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  date date not null,
  time time,
  text text not null check (char_length(text) between 1 and 200)
);
alter table public.tasks enable row level security;
create policy "own tasks" on public.tasks for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
grant select, insert, update, delete on public.tasks to authenticated;
