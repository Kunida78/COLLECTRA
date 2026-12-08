// Local offline-first database (Drift/SQLite).
// Run codegen after edits: dart run build_runner build --delete-conflicting-outputs
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

// Platform-specific executor setup, resolved at compile time.
import 'database_stub.dart' if (dart.library.io) 'database_native.dart' as impl;

part 'database.g.dart';

class Cards extends Table {
  TextColumn get id => text()(); // {game}-{set}-{number}
  TextColumn get setId => text()();
  TextColumn get gameId => text()();
  TextColumn get number => text()();
  TextColumn get name => text()();
  TextColumn get rarity => text().nullable()();
  TextColumn get cardType => text().nullable()();
  TextColumn get imageUrl => text().nullable()();
  RealColumn get marketPrice => real().nullable()();
  TextColumn get attributes => text().nullable()(); // JSON-encoded map

  @override
  Set<Column> get primaryKey => {id};
}

class CollectionItems extends Table {
  TextColumn get id => text().clientDefault(() => DateTime.now().microsecondsSinceEpoch.toString())();
  TextColumn get cardId => text().nullable()();
  TextColumn get gameId => text().nullable()();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  TextColumn get condition => text().withDefault(const Constant('near-mint'))();
  TextColumn get grade => text().nullable()();
  RealColumn get purchasePrice => real().nullable()();
  TextColumn get purchaseDate => text().nullable()();
  BoolColumn get isFoil => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  // custom photocard entry (cardId null)
  TextColumn get customName => text().nullable()();
  TextColumn get customGroup => text().nullable()();
  TextColumn get customMember => text().nullable()();
  TextColumn get imagePath => text().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class WishlistItems extends Table {
  TextColumn get id => text().clientDefault(() => DateTime.now().microsecondsSinceEpoch.toString())();
  TextColumn get cardId => text().nullable()();
  TextColumn get gameId => text().nullable()();
  RealColumn get targetPrice => real().nullable()();
  IntColumn get priority => integer().withDefault(const Constant(1))();
  IntColumn get quantity => integer().withDefault(const Constant(1))();
  TextColumn get notes => text().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Cards, CollectionItems, WishlistItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// Named constructor for tests: in-memory or custom executor,
  /// bypassing platform channels (path_provider).
  AppDatabase.forTest(QueryExecutor e) : super(e);

  @override
  int get schemaVersion => 1;

  // ---- cards ----
  Future<void> upsertCards(Iterable<CardsCompanion> rows) =>
      batch((b) => b.insertAllOnConflictUpdate(cards, rows.toList()));

  Future<List<Card>> cardsForSet(String setId) =>
      (select(cards)..where((c) => c.setId.equals(setId))).get();

  Future<List<Card>> searchCards(String query, {String? gameId, int limit = 50}) =>
      (select(cards)
            ..where((c) {
              var f = c.name.lower().like('%${query.toLowerCase()}%');
              if (gameId != null) f = f & c.gameId.equals(gameId);
              return f;
            })
            ..limit(limit))
          .get();

  // ---- collection ----
  Stream<List<CollectionItem>> watchCollection({String? gameId}) {
    final q = select(collectionItems);
    if (gameId != null) q.where((c) => c.gameId.equals(gameId));
    return q.watch();
  }

  Future<int> addCollectionItem(CollectionItemsCompanion item) =>
      into(collectionItems).insert(item);

  Future<void> removeCollectionItem(String id) =>
      (delete(collectionItems)..where((c) => c.id.equals(id))).go();

  Future<void> upsertCollectionFromCloud(Map<String, dynamic> r) =>
      into(collectionItems).insertOnConflictUpdate(CollectionItemsCompanion.insert(
        id: Value(r['id'] as String),
        cardId: Value(r['card_id'] as String?),
        gameId: Value(r['game_id'] as String?),
        // Value() needed for non-primary fields with defaults
        quantity: Value((r['quantity'] as int?) ?? 1),
        condition: Value((r['condition'] as String?) ?? 'near-mint'),
        purchasePrice: Value((r['purchase_price'] as num?)?.toDouble()),
        notes: Value(r['notes'] as String?),
        customName: Value(r['custom_name'] as String?),
        customGroup: Value(r['custom_group'] as String?),
        customMember: Value(r['custom_member'] as String?),
        syncStatus: const Value('synced'),
        updatedAt: DateTime.now(),
      ));

  Future<void> upsertWishlistFromCloud(Map<String, dynamic> r) =>
      into(wishlistItems).insertOnConflictUpdate(WishlistItemsCompanion.insert(
        id: Value(r['id'] as String),
        cardId: Value(r['card_id'] as String?),
        gameId: Value(r['game_id'] as String?),
        // Value() needed for non-primary fields with defaults
        targetPrice: Value((r['target_price'] as num?)?.toDouble()),
        priority: Value((r['priority'] as int?) ?? 1),
        quantity: Value((r['quantity'] as int?) ?? 1),
        notes: Value(r['notes'] as String?),
        syncStatus: const Value('synced'),
        updatedAt: DateTime.now(),
      ));

  // ---- wishlist ----
  Stream<List<WishlistItem>> watchWishlist() => select(wishlistItems).watch();

  Future<int> addWishlistItem(WishlistItemsCompanion item) =>
      into(wishlistItems).insert(item);

  Future<void> removeWishlistItem(String id) =>
      (delete(wishlistItems)..where((w) => w.id.equals(id))).go();

  // ---- set completion (for recommendations) ----
  Future<Map<String, int>> ownedCountsPerSet() async {
    final rows = await customSelect(
      'SELECT set_id, COUNT(DISTINCT card_id) AS n '
      'FROM collection_items JOIN cards ON cards.id = collection_items.card_id '
      'WHERE card_id IS NOT NULL GROUP BY set_id',
      readsFrom: {collectionItems, cards},
    ).get();
    return {for (final r in rows) r.read<String>('set_id'): r.read<int>('n')};
  }
}

QueryExecutor _open() => impl.openConnection();

/// In-memory instance for tests (no platform channels needed).
AppDatabase testDatabase() => AppDatabase.forTest(impl.openInMemory());

