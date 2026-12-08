# API roadmap (backend/)

Backend = Supabase. All tables under `backend/supabase_schema.sql`.
Row-level security: every table keyed by `auth.uid()`.

REST/edge functions (Deno, deployed as Supabase Edge Functions):
- `POST /functions/v1/sync`        — batch push local Drift changes
- `GET  /functions/v1/price/:cardId` — cached market price (poll TCGcsv daily into `cards.market_price`)
- `POST /functions/v1/scan`        — optional server-side matching fallback (client model first)
- `GET  /functions/v1/recs/:userId` — recommendations if you move the engine server-side later

Environment: `.env` with SUPABASE_URL, SUPABASE_ANON_KEY, POKEMONTCG_API_KEY.
