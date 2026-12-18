-- EduPlanner: Supabase SQL Editor-এ পুরোটা একবার Run করুন

create table if not exists courses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  code text not null,
  name text not null,
  created_at timestamptz default now()
);

create table if not exists class_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  course_id uuid not null references courses(id) on delete cascade,
  class_date date not null,
  topic text not null,
  created_at timestamptz default now()
);

create table if not exists exams (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  course_id uuid not null references courses(id) on delete cascade,
  exam_type text not null,
  syllabus text default '',
  exam_date date not null,
  done boolean not null default false,
  created_at timestamptz default now()
);

alter table courses enable row level security;
alter table class_sessions enable row level security;
alter table exams enable row level security;

create policy "own courses" on courses for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own sessions" on class_sessions for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own exams" on exams for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());