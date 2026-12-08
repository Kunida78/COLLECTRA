# TCG & Photocard Inventory — Architecture

## Overview
A Flutter app that lets collectors manage collections and wishlists for
TCGs (Pokemon, One Piece Card Game, Riftbound) and K-Pop photocards,
with card scanning (image recognition) and collection recommendations.

## Tech stack
| Layer | Choice | Why |
|---|---|---|
| Mobile app | Flutter + Riverpod | Cross-platform, good offline support |
| Local DB | Drift (SQLite) | Offline-first; collection works without network |
| Sync/backend | Supabase (Postgres + Auth + Storage) | Free tier, realtime, easy Flutter SDK |
| Card data | PokéTCG API, TCGdex (One Piece), YGOProDeck-style CSVs for Riftbound; TCGplayer/TCGcsv price data | See DATA_SOURCES.md |
| Card scanning | onnxruntime plugin + mobile/embedded set identification model (PokéTCG's card detection model) OR Google ML Kit Text Recognition on card title/number + fuzzy match to dataset | Works offline-ish, cheap |
| Photocards | Manual entry + album/photocard template metadata; scan via OCR optional | Photocards have no public API; crowd-sourced dataset |

## Data model (Postgres / Drift)

users(id, email, display_name)

games(id, slug PK, name)              -- 'pokemon', 'one-piece', 'riftbound', 'kpop'
sets(id, slug PK, game_id, name, release_date, card_count)
cards(
  id PK, set_id FK, game_id,
  number, name, rarity, card_type,    -- e.g. Leader/Character for One Piece
  image_url, market_price, attributes jsonb  -- flex field: hp, stage, member, group, etc.
)

collection_items(
  id PK, user_id FK, card_id FK nullable,
  quantity, condition, grade, purchase_price, purchase_date,
  is_foil, notes,
  -- photocard support: card_id nullable when custom entry
  custom_name, custom_group, custom_member, image_path
)

wishlist_items(id PK, user_id, card_id, target_price, priority, quantity, notes)

scan_jobs(id PK, user_id, image_path, matched_card_id, confidence, status)

## Recommendations engine (v1, simple + explainable)
1. Completion score per set: owned / total cards in set.
2. "Next cards" = cards from your most-collected sets that you don't own,
   weighted by rarity availability and price ceiling you set.
3. Wishlist-aware: prioritize wishlist items that appear in near-complete sets.
4. Later: vector similarity on card attributes (type/member) using
   "collectors who own X also own Y" co-occurrence counts.

## App screens
- Home / dashboard (collection value, set completion rings)
- Collection (filter by game/set, grid view, condition tags)
- Wishlist (price targets, sort by priority)
- Scanner (camera -> match -> confirm/add)
- Recommendations
- Settings (games enabled, sync account)

## Offline-first flow
All writes go to local Drift DB first -> background sync worker pushes
to Supabase when online -> pull delta on login/refresh.
