-- Supabase schema (run in Supabase SQL editor)
create extension if not exists "uuid-ossp";

create table games (
  slug text primary key,
  name text not null
);
insert into games (slug, name) values
  ('pokemon','Pokemon TCG'),
  ('one-piece','One Piece Card Game'),
  ('riftbound','Riftbound'),
  ('kpop','K-Pop Photocards');

create table sets (
  slug text primary key,
  game_id text references games(slug),
  name text not null,
  release_date date,
  card_count int
);

create table cards (
  id text primary key,               -- {game}-{set}-{number}
  set_id text references sets(slug),
  game_id text references games(slug),
  number text,
  name text not null,
  rarity text,
  card_type text,
  image_url text,
  market_price numeric,
  attributes jsonb default '{}'
);
create index on cards (game_id, set_id);
create index on cards using gin (attributes);

create table collection_items (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users not null,
  card_id text references cards(id),
  quantity int default 1,
  condition text default 'near-mint',
  grade text,
  purchase_price numeric,
  purchase_date date,
  is_foil boolean default false,
  notes text,
  custom_name text, custom_group text, custom_member text, image_path text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table wishlist_items (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users not null,
  card_id text references cards(id),
  target_price numeric,
  priority int default 1,
  quantity int default 1,
  notes text,
  created_at timestamptz default now()
);

create table scan_jobs (
  id uuid primary key default uuid_generate_v4(),
  user_id uuid references auth.users not null,
  image_path text,
  matched_card_id text references cards(id),
  confidence real,
  status text default 'pending'
);

-- Row Level Security
alter table collection_items enable row level security;
alter table wishlist_items   enable row level security;
alter table scan_jobs        enable row level security;

create policy "own collection" on collection_items
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own wishlist" on wishlist_items
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own scans" on scan_jobs
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- cards/sets/games are public read
alter table cards enable row level security;
alter table sets  enable row level security;
alter table games enable row level security;
create policy "public read cards" on cards for select using (true);
create policy "public read sets"  on sets  for select using (true);
create policy "public read games" on games for select using (true);

-- default grants for the anon/authenticated roles (required for REST access)
grant usage on schema public to anon, authenticated;
grant select on cards, sets, games to anon, authenticated;
grant all on collection_items, wishlist_items, scan_jobs to authenticated;
