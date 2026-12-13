-- Al Hesba initial schema.
--
-- Conventions:
--   * Money is stored as bigint minor units (piastres for EGP) in
--     *_minor columns, never as floats.
--   * Every user-owned row has user_id = auth.uid() and row level security.
--   * Timestamps are timestamptz in UTC; the app shows Cairo time.

create extension if not exists "pgcrypto";

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------

create type public.transaction_kind as enum ('income', 'expense', 'transfer');
create type public.transaction_source as enum ('manual', 'voice', 'sms', 'notification', 'email', 'statement', 'recurring');
create type public.account_kind as enum ('cash', 'bank', 'card', 'wallet', 'savings');
create type public.recurrence_interval as enum ('weekly', 'monthly', 'quarterly', 'yearly');
create type public.goal_plan as enum ('easy', 'balanced', 'intensive');
create type public.goal_status as enum ('active', 'paused', 'achieved', 'archived');

-- ---------------------------------------------------------------------------
-- Helpers
-- ---------------------------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- Profiles (one per auth user)
-- ---------------------------------------------------------------------------

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text,
  locale text not null default 'ar' check (locale in ('ar', 'en')),
  currency char(3) not null default 'EGP',
  monthly_income_minor bigint check (monthly_income_minor >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger profiles_updated_at before update on public.profiles
  for each row execute function public.set_updated_at();

-- Create a profile automatically when someone signs up.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id) values (new.id);
  return new;
end;
$$;

create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- Accounts (cash, bank accounts, cards, wallets)
-- ---------------------------------------------------------------------------

create table public.accounts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  name text not null,
  kind public.account_kind not null default 'cash',
  institution text,               -- e.g. 'cib', 'nbe', 'valu'; matches sms_parser bankId
  mask text,                      -- last digits of card/account, used to match SMS
  currency char(3) not null default 'EGP',
  opening_balance_minor bigint not null default 0,
  is_archived boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index accounts_user_idx on public.accounts (user_id);
create trigger accounts_updated_at before update on public.accounts
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Categories. user_id null = built-in category visible to everyone.
-- ---------------------------------------------------------------------------

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  user_id uuid default auth.uid() references auth.users (id) on delete cascade,
  kind public.transaction_kind not null,
  name_ar text not null,
  name_en text not null,
  icon text,
  is_essential boolean not null default false,  -- used by spending-cut plans
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

create index categories_user_idx on public.categories (user_id);

insert into public.categories (kind, name_ar, name_en, icon, is_essential, sort_order) values
  ('income',  'راتب',           'Salary',            'work',            false, 10),
  ('income',  'عمل حر',         'Freelance',         'laptop',          false, 20),
  ('income',  'دخل آخر',        'Other income',      'payments',        false, 90),
  ('expense', 'إيجار وسكن',     'Rent & housing',    'home',            true,  10),
  ('expense', 'بقالة',          'Groceries',         'shopping_cart',   true,  20),
  ('expense', 'مواصلات',        'Transport',         'directions_car',  true,  30),
  ('expense', 'فواتير ومرافق',  'Bills & utilities', 'receipt',         true,  40),
  ('expense', 'موبايل وإنترنت', 'Mobile & internet', 'wifi',            true,  50),
  ('expense', 'صحة',            'Health',            'health_and_safety', true, 60),
  ('expense', 'تعليم',          'Education',         'school',          true,  70),
  ('expense', 'مطاعم وقهوة',    'Eating out',        'restaurant',      false, 80),
  ('expense', 'تسوق',           'Shopping',          'shopping_bag',    false, 90),
  ('expense', 'ترفيه',          'Entertainment',     'movie',           false, 100),
  ('expense', 'أقساط وديون',    'Installments & debt', 'credit_card',   true,  110),
  ('expense', 'مصروفات أخرى',   'Other spending',    'more_horiz',      false, 900);

-- ---------------------------------------------------------------------------
-- Recurring items (salary, rent, subscriptions)
-- ---------------------------------------------------------------------------

create table public.recurring_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  account_id uuid references public.accounts (id) on delete set null,
  category_id uuid references public.categories (id) on delete set null,
  kind public.transaction_kind not null,
  name text not null,
  amount_minor bigint not null check (amount_minor > 0),
  currency char(3) not null default 'EGP',
  interval public.recurrence_interval not null default 'monthly',
  day_of_month smallint check (day_of_month between 1 and 31),
  starts_on date not null default current_date,
  ends_on date,
  next_due_on date,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index recurring_items_user_idx on public.recurring_items (user_id);
create trigger recurring_items_updated_at before update on public.recurring_items
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Transactions
-- ---------------------------------------------------------------------------

create table public.transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  account_id uuid references public.accounts (id) on delete set null,
  category_id uuid references public.categories (id) on delete set null,
  recurring_item_id uuid references public.recurring_items (id) on delete set null,
  kind public.transaction_kind not null,
  amount_minor bigint not null check (amount_minor > 0),  -- sign comes from kind
  currency char(3) not null default 'EGP',
  occurred_at timestamptz not null default now(),
  merchant text,
  note text,
  source public.transaction_source not null default 'manual',
  -- For automatic sources: the raw text and a hash to avoid double-logging
  -- the same SMS. Raw text is kept so parsing can be re-run when rules improve.
  source_raw text,
  source_hash text,
  is_confirmed boolean not null default true,  -- false = auto-logged, waiting for the user
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, source_hash)
);

create index transactions_user_time_idx on public.transactions (user_id, occurred_at desc);
create index transactions_category_idx on public.transactions (category_id);
create trigger transactions_updated_at before update on public.transactions
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Goals
-- ---------------------------------------------------------------------------

create table public.goals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  name text not null,
  target_minor bigint not null check (target_minor > 0),
  saved_minor bigint not null default 0 check (saved_minor >= 0),
  currency char(3) not null default 'EGP',
  target_date date,
  plan public.goal_plan,
  monthly_contribution_minor bigint check (monthly_contribution_minor >= 0),
  status public.goal_status not null default 'active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index goals_user_idx on public.goals (user_id);
create trigger goals_updated_at before update on public.goals
  for each row execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Monthly summary view (income, spending, surplus)
-- ---------------------------------------------------------------------------

create view public.monthly_summary
with (security_invoker = true) as
select
  user_id,
  date_trunc('month', occurred_at at time zone 'Africa/Cairo')::date as month,
  currency,
  coalesce(sum(amount_minor) filter (where kind = 'income'), 0)  as income_minor,
  coalesce(sum(amount_minor) filter (where kind = 'expense'), 0) as expense_minor,
  coalesce(sum(amount_minor) filter (where kind = 'income'), 0)
    - coalesce(sum(amount_minor) filter (where kind = 'expense'), 0) as surplus_minor
from public.transactions
where is_confirmed
group by user_id, 2, currency;

-- ---------------------------------------------------------------------------
-- Row level security
-- ---------------------------------------------------------------------------

alter table public.profiles        enable row level security;
alter table public.accounts        enable row level security;
alter table public.categories      enable row level security;
alter table public.recurring_items enable row level security;
alter table public.transactions    enable row level security;
alter table public.goals           enable row level security;

create policy "own profile" on public.profiles
  for all using (id = (select auth.uid())) with check (id = (select auth.uid()));

create policy "own accounts" on public.accounts
  for all using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create policy "read built-in and own categories" on public.categories
  for select using (user_id is null or user_id = (select auth.uid()));
create policy "insert own categories" on public.categories
  for insert with check (user_id = (select auth.uid()));
create policy "update own categories" on public.categories
  for update using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "delete own categories" on public.categories
  for delete using (user_id = (select auth.uid()));

create policy "own recurring items" on public.recurring_items
  for all using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create policy "own transactions" on public.transactions
  for all using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create policy "own goals" on public.goals
  for all using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
