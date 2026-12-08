# Collectra — TCG & Photocard Inventory

Live site: **https://collectra-4a7da.web.app**

A Flutter app for cataloging trading cards (Pokemon, Riftbound) and K-pop
photocards — with a searchable 3,000+ card catalog, wishlist cart,
collection tracking, and an offline-first database that runs in the browser.
Huge Credits to Jessie Abbygil, Christherressa Eduward, Marcelus Mickelson and Daniel Bonaventure for supporting this project, hopefully will be helping more in this project.

## Live deployment

- **Web**: Firebase Hosting (this repo deploys `app/build/web`)
- **Backend**: Supabase (Postgres + Auth) — schema in `backend/supabase_schema.sql`

## Project structure

```
tcg-inventory/
├── app/            Flutter app (web + Windows targets)
│   ├── lib/
│   │   ├── features/       dashboard, collection, catalog, cart, auth
│   │   ├── data/           Drift (SQLite) database, web-wasm compatible
│   │   ├── repositories/   card import + Supabase sync
│   │   ├── services/       catalog bootstrap, recommendations
│   │   └── shared/         Collectra design system (theme, widgets, starfield)
│   ├── assets/catalog/     card datasets (pokemon.json, riftbound.json)
│   └── web/                web entry + sqlite wasm worker
├── backend/
│   ├── supabase_schema.sql — full DB schema with RLS policies
│   └── scripts/import_cards.dart — dataset importer (PokéTCG API, TCGcsv)
├── data/                   generated card datasets
└── docs/                   architecture + data source docs
```

## Running locally

```bash
cd app
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # Drift codegen
flutter run -d windows       # or: flutter run -d chrome
```

## Deploying the web app

```bash
cd app
flutter build web --release
firebase deploy --only hosting
```

## Regenerating card datasets

```bash
dart run backend/scripts/import_cards.dart pokemon
dart run backend/scripts/import_cards.dart riftbound
# then copy data/<game>/cards.json -> app/assets/catalog/<game>.json
```

## Configuration

`app/assets/env` (web) and `app/.env` (desktop) hold:
- `SUPABASE_URL`, `SUPABASE_ANON_KEY` — publishable keys, safe for client apps.
  Security is enforced by Row-Level Security in the schema.

Never put secret API keys (OpenAI/Anthropic/etc.) in these files —
they ship to every browser. Use a server-side proxy instead.

## Tech stack

Flutter · Riverpod · Drift (SQLite + wasm on web) · Supabase · Firebase Hosting
