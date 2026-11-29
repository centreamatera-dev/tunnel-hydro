-- À coller dans Supabase : SQL Editor > New query > Run

create table if not exists public.leads (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  prenom        text not null check (char_length(prenom) between 1 and 80),
  telephone     text not null check (telephone ~ '^\+33[67][0-9]{8}$'),
  email         text not null check (char_length(email) between 5 and 120),
  consentement  boolean not null check (consentement = true),
  source        text not null default 'direct',
  utm_medium    text,
  utm_campaign  text,
  utm_content   text,
  statut        text not null default 'nouveau'
);

-- Sécurité : le public peut ENVOYER un contact, jamais en LIRE.
alter table public.leads enable row level security;

drop policy if exists "formulaire_insertion" on public.leads;
create policy "formulaire_insertion"
  on public.leads for insert
  to anon
  with check (consentement = true);

revoke all on public.leads from anon;
grant insert on public.leads to anon;

-- Vous lisez vos contacts depuis le tableau de bord Supabase (Table Editor).
