-- InvoiceFlow database. Paste this whole file into Supabase > SQL Editor > New query > Run.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  biz text not null default '',
  email text default '',
  addr text default '',
  pay text default '',
  cur text not null default 'USD',
  tax numeric not null default 0,
  notes text default 'Thank you for your business.',
  updated_at timestamptz not null default now()
);

create table if not exists public.invoices (
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  id bigint not null,
  n int not null,
  client text not null,
  email text not null default '',
  addr text default '',
  items jsonb not null default '[]',
  disc numeric not null default 0,
  tax numeric not null default 0,
  cur text not null default 'USD',
  notes text default '',
  issued date not null,
  due date not null,
  paid boolean not null default false,
  paid_on date,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- Privacy: each person can only see and change their own rows.
alter table public.profiles enable row level security;
alter table public.invoices enable row level security;

drop policy if exists "own profile" on public.profiles;
create policy "own profile" on public.profiles
  for all to authenticated
  using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

drop policy if exists "own invoices" on public.invoices;
create policy "own invoices" on public.invoices
  for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- Access: let signed-in users reach their tables (row level security above still limits them to their own rows).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.profiles to authenticated;
grant select, insert, update, delete on public.invoices to authenticated;
