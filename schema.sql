-- Run in the Supabase SQL editor. Review policies before production.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  phone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.destinations (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  description text not null default '',
  region text,
  image_url text,
  highlights jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);
create table if not exists public.hotels (
  id uuid primary key default gen_random_uuid(),
  destination_slug text references public.destinations(slug),
  name text not null,
  description text,
  contact_details jsonb not null default '{}'::jsonb,
  verified boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.packages (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  duration text,
  price numeric(12,2),
  active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.bookings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  booking_type text not null check (booking_type in ('hotel','package','activity')),
  details jsonb not null default '{}'::jsonb,
  status text not null default 'pending' check (status in ('pending','confirmed','cancelled','completed')),
  created_at timestamptz not null default now()
);
create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null,
  phone text,
  interest text,
  travel_details text,
  message text not null,
  status text not null default 'new',
  created_at timestamptz not null default now()
);
create table if not exists public.reviews (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  destination_slug text references public.destinations(slug),
  rating int not null check (rating between 1 and 5),
  review text not null,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.destinations enable row level security;
alter table public.hotels enable row level security;
alter table public.packages enable row level security;
alter table public.bookings enable row level security;
alter table public.enquiries enable row level security;
alter table public.reviews enable row level security;

create policy "Users read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Users insert own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "Users update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Public read destinations" on public.destinations for select using (true);
create policy "Public read verified hotels" on public.hotels for select using (verified = true);
create policy "Public read active packages" on public.packages for select using (active = true);
create policy "Users read own bookings" on public.bookings for select using (auth.uid() = user_id);
create policy "Users create own bookings" on public.bookings for insert with check (auth.uid() = user_id);
create policy "Users read own reviews" on public.reviews for select using (published = true or auth.uid() = user_id);
create policy "Users create own reviews" on public.reviews for insert with check (auth.uid() = user_id);
-- Enquiries are inserted server-side with the service-role key; do not grant public table access.
-- Admin writes should be implemented using server-side authorization and audited admin routes.
