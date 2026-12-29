-- Market Ledger: user-owned sales data
-- Run this in the Supabase SQL editor after connecting a project.

create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  product text not null check (char_length(trim(product)) > 0),
  quantity integer not null check (quantity > 0),
  price numeric(12,2) not null check (price >= 0),
  cost numeric(12,2) not null check (cost >= 0),
  payment text not null default 'Cash',
  sold_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

create index if not exists sales_user_sold_at_idx on public.sales (user_id, sold_at desc);

alter table public.sales enable row level security;

create policy "Users can read their own sales"
  on public.sales for select
  using (auth.uid() = user_id);

create policy "Users can add their own sales"
  on public.sales for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own sales"
  on public.sales for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete their own sales"
  on public.sales for delete
  using (auth.uid() = user_id);
