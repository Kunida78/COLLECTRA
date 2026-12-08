# Data sources per game

## Pokemon (best-documented)
- **PokéTCG API** — https://pokemontcg.io/ (free API key). Sets, cards, images, prices (TCGplayer). `https://api.pokemontcg.io/v2/cards?q=set.id:base1`
- **TCGcsv** — https://tcgcsv.com/ daily price/category dumps (good for bulk price refresh).

## One Piece Card Game
- **punk-records** — https://github.com/buhbbl/punk-records — static JSON mirror of the official
  en.onepiece-cardgame.com cardlist: all packs, cards, official card images. Used by
  `backend/scripts/import_cards.dart one-piece` (no API key needed). ~5100 cards across 62 packs.
- Note: TCGdex is Pokémon-only despite earlier docs suggesting otherwise; the `?game=one-piece`
  query on api.tcgdex.net returns an empty list.
- Price data: TCGcsv / TCGplayer Riftbound-style category export can be layered on later.

## Riftbound (League of Legends TCG)
- **TCGcsv** — https://tcgcsv.com — works after all. Endpoints (category 89 = Riftbound):
  - Groups: `https://tcgcsv.com/tcgplayer/89/groups`
  - Products per set: `https://tcgcsv.com/tcgplayer/89/{groupId}/products`
  - Prices per set: `https://tcgcsv.com/tcgplayer/89/{groupId}/prices` (field is `marketPrice`)
- Requires a browser-like User-Agent (default Dart/curl UA gets blocked with a friendly error).
- `backend/scripts/import_cards.dart riftbound` imports Origins, Proving Grounds,
  Spiritforged, Unleashed, Vendetta, Radiance (~1500 card singles with prices & images).

## K-Pop photocards
- No API exists. Options:
  - Seed a curated dataset of popular groups/members/albums in `data/kpop/` (JSON you author).
  - Let users add custom entries (already modeled: `collection_items.custom_*`).
  - Optional: KpopMart/etc have no open API; community lists on GitHub ("kpop photocard database") can seed artists/members.

## Import pipeline
`backend/scripts/import_cards.dart` (or a small Node script) reads
`data/<game>/*.json`, normalizes to the `cards` schema above, and
upserts into Supabase. Keep raw snapshots in `data/raw/` for re-runs.

Normalization rules:
- `id` = `{game}-{setSlug}-{number}` e.g. `pokemon-base1-004`
- `attributes` holds game-specific fields so one schema serves all games
  (Pokemon: hp/types/stage; One Piece: color/power/attribute;
  Riftbound: cost/region; K-pop: group/member/album/era).
