import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:tcg_inventory/data/database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = testDatabase());
  tearDown(() => db.close());

  test('add & read collection items', () async {
    await db.addCollectionItem(CollectionItemsCompanion.insert(
      cardId: const Value('pokemon-base1-004'),
      gameId: const Value('pokemon'),
      updatedAt: DateTime.now(),
    ));
    final items = await db.watchCollection().first;
    expect(items.length, 1);
    expect(items.first.syncStatus, 'pending');
  });

  test('upsertCards dedupes on conflict by id', () async {
    final row = (id: 'pokemon-base1-004', setId: 'base1', gameId: 'pokemon',
        number: '004', name: 'Charizard');
    await db.upsertCards([
      CardsCompanion.insert(
        id: row.id, setId: row.setId, gameId: row.gameId,
        number: row.number, name: row.name,
      ),
      CardsCompanion.insert(
        id: row.id, setId: row.setId, gameId: row.gameId,
        number: row.number, name: row.name, // duplicate id
      ),
    ]);
    final cards = await db.cardsForSet('base1');
    expect(cards.length, 1);
  });

  test('wishlist add & remove', () async {
    final id = await db.addWishlistItem(WishlistItemsCompanion.insert(
      cardId: const Value('one-piece-st-01-001'),
      gameId: const Value('one-piece'),
      updatedAt: DateTime.now(),
    ));
    var items = await db.watchWishlist().first;
    expect(items.length, 1);
    await db.removeWishlistItem(items.first.id);
    items = await db.watchWishlist().first;
    expect(items, isEmpty);
    expect(id, isNotNull);
  });
}
