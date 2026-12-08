# TCG & Photocard Inventory App

Flutter app for collecting TCGs (Pokemon, One Piece, Riftbound) and K-Pop photocards.

## Setup
1. Install Flutter: https://docs.flutter.dev/get-started/install/windows
2. `flutter create . --project-name tcg_inventory --platforms android,ios`
3. Create a Supabase project, run `../backend/supabase_schema.sql`, put URL + anon key in `.env`
4. `flutter pub get && flutter run`

## Structure
```
lib/
  main.dart            entry, Riverpod providers, Supabase init
  models/              Card, CollectionItem, WishlistItem
  data/                Drift local DB + DAOs
  repositories/        sync, api fetchers per game
  services/            scanner (ML Kit / onnx), recommendations
  features/
    collection/  wishlist/  scanner/  recommendations/  settings/
  shared/              theme, common widgets
```
See ../docs/ARCHITECTURE.md for the full design and ../docs/DATA_SOURCES.md for datasets.
