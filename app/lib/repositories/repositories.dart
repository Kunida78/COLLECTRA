// Repository layer: fetch card catalogs from public APIs into local DB,
// and push local collection/wishlist changes to Supabase.
import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart' show supabaseEnabled;
import 'package:drift/drift.dart' show Value;

import '../data/database.dart';

class CardRepository {
  CardRepository(this._db);
  final AppDatabase _db;

  Future<CardsCompanion> _row(Map<String, dynamic> c) async => CardsCompanion.insert(
        id: c['id'] as String,
        setId: c['set_id'] as String,
        gameId: c['game_id'] as String,
        number: c['number']?.toString() ?? '',
        name: c['name'] as String,
        rarity: Value(c['rarity'] as String?),
        cardType: Value(c['card_type'] as String?),
        imageUrl: Value(c['image_url'] as String?),
        marketPrice: Value((c['market_price'] as num?)?.toDouble()),
        attributes: Value(jsonEncode(c['attributes'] ?? {})),
      );

  /// Import a dataset JSON (same shape produced by backend/scripts/import_cards.dart).
  Future<int> importFromJson(String jsonString) async {
    final list = jsonDecode(jsonString) as List;
    final rows = [for (final c in list) await _row(c)];
    await _db.upsertCards(rows);
    return rows.length;
  }

  /// Pull the card catalog from Supabase (assumes import script already uploaded it).
  Future<int> pullFromSupabase() async {
    final client = Supabase.instance.client;
    final data = await client.from('cards').select();
    final rows = [for (final c in (data as List)) await _row(c)];
    await _db.upsertCards(rows);
    return rows.length;
  }

  Future<List<Card>> search(String query, {String? gameId, int limit = 50}) =>
      _db.searchCards(query, gameId: gameId, limit: limit);

  Future<List<Card>> cardsForSet(String setId) => _db.cardsForSet(setId);
}

/// Offline-first sync: push locally-pending rows to Supabase, mark them synced.
class SyncRepository {
  SyncRepository(this._db);
  final AppDatabase _db;

  Future<void> pushPending() async {
    if (!supabaseEnabled) return; // offline mode
    final client = Supabase.instance.client;
    if (client.auth.currentUser == null) return;

    final pendingCollection = await (await _db.watchCollection().first)
        .where((c) => c.syncStatus == 'pending')
        .toList();
    for (final item in pendingCollection) {
      await client.from('collection_items').upsert({
        'id': item.id,
        'card_id': item.cardId,
        'quantity': item.quantity,
        'condition': item.condition,
        'grade': item.grade,
        'purchase_price': item.purchasePrice,
        'is_foil': item.isFoil,
        'notes': item.notes,
        'custom_name': item.customName,
        'custom_group': item.customGroup,
        'custom_member': item.customMember,
        'image_path': item.imagePath,
      });
      await (_db.update(_db.collectionItems)
            ..where((c) => c.id.equals(item.id)))
          .write(const CollectionItemsCompanion(syncStatus: Value('synced')));
    }

    final pendingWishlist =
        (await _db.watchWishlist().first).where((w) => w.syncStatus == 'pending');
    for (final item in pendingWishlist) {
      await client.from('wishlist_items').upsert({
        'id': item.id,
        'card_id': item.cardId,
        'target_price': item.targetPrice,
        'priority': item.priority,
        'quantity': item.quantity,
        'notes': item.notes,
      });
      await (_db.update(_db.wishlistItems)
            ..where((w) => w.id.equals(item.id)))
          .write(const WishlistItemsCompanion(syncStatus: Value('synced')));
    }
  }

  /// Pull signed-in user's collection + wishlist from Supabase into local DB.
  Future<void> pullCloud() async {
    if (!supabaseEnabled) return;
    final client = Supabase.instance.client;
    final user = client.auth.currentUser;
    if (user == null) return;

    final rows = await client
        .from('collection_items')
        .select()
        .eq('user_id', user.id);
    for (final r in (rows as List)) {
      await _db.upsertCollectionFromCloud(r);
    }

    final wl = await client
        .from('wishlist_items')
        .select()
        .eq('user_id', user.id);
    for (final r in (wl as List)) {
      await _db.upsertWishlistFromCloud(r);
    }
  }

  Future<void> pushPendingWithRetry() async {
    try {
      await pushPending();
    } catch (_) {
      // retried on next connectivity change / app start
    }
  }
}
