// Cart-style wishlist, modelled after Collectr/Shiny: items with quantities,
// live market-value total, priority, and a "checkout" action that moves
// everything into the collection in one tap.
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database.dart' as model;
import '../../shared/providers.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist Cart')),
      body: items.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          return FutureBuilder<Map<String, model.Card?>>(
            future: _loadCards(ref, data),
            builder: (context, snap) {
              final cards = snap.data ?? {};
              final totalValue = data.fold<double>(0, (sum, w) {
                final c = cards[w.cardId];
                final unit = c?.marketPrice ?? w.targetPrice ?? 0;
                return sum + unit * w.quantity;
              });

              return Column(
                children: [
                  Container(
                    margin: const EdgeInsets.all(12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Cart total',
                                    style: Theme.of(context).textTheme.labelMedium),
                                Text(data.isEmpty
                                        ? '—'
                                        : '\$${totalValue.toStringAsFixed(2)}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall),
                              ],
                            ),
                            const Spacer(),
                            FilledButton.icon(
                              icon: const Icon(Icons.inventory_2),
                              label: const Text('Add all to collection'),
                              onPressed: data.isEmpty
                                  ? null
                                  : () => _checkout(context, ref, data, cards),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                            '${data.length} items · '
                            '${data.fold<int>(0, (s, w) => s + w.quantity)} copies',
                            style: Theme.of(context).textTheme.labelSmall),
                      ],
                    ),
                  ),
                  Expanded(
                    child: data.isEmpty
                        ? const Center(
                            child: Text('Your cart is empty.\n'
                                'Add cards from the Catalog or Missing tabs.'))
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            itemCount: data.length,
                            itemBuilder: (context, i) =>
                                _CartTile(item: data[i], card: cards[data[i].cardId]),
                          ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<Map<String, model.Card?>> _loadCards(
      WidgetRef ref, List<model.WishlistItem> items) async {
    final db = ref.read(databaseProvider);
    final out = <String, model.Card?>{};
    for (final w in items) {
      if (w.cardId != null && !out.containsKey(w.cardId)) {
        final rows = await (db.select(db.cards)
              ..where((c) => c.id.equals(w.cardId!)))
            .get();
        out[w.cardId!] = rows.isEmpty ? null : rows.first;
      }
    }
    return out;
  }

  Future<void> _checkout(
    BuildContext context,
    WidgetRef ref,
    List<model.WishlistItem> items,
    Map<String, model.Card?> cards,
  ) async {
    final db = ref.read(databaseProvider);
    var added = 0;
    for (final w in items) {
      if (w.cardId == null) continue;
      await db.addCollectionItem(model.CollectionItemsCompanion.insert(
        cardId: Value(w.cardId),
        gameId: Value(cards[w.cardId]?.gameId),
        quantity: Value(w.quantity),
        purchasePrice: Value(cards[w.cardId]?.marketPrice),
        updatedAt: DateTime.now(),
      ));
      await db.removeWishlistItem(w.id);
      added += w.quantity;
    }
    ref.invalidate(collectionProvider);
    ref.invalidate(wishlistProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Added $added cards to your collection 🎉')));
    }
  }
}

class _CartTile extends ConsumerWidget {
  const _CartTile({required this.item, this.card});
  final model.WishlistItem item;
  final model.Card? card;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final price = card?.marketPrice ?? item.targetPrice;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: card?.imageUrl != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(card!.imageUrl!,
                    width: 42, height: 58, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.style)))
            : const Icon(Icons.style),
        title: Text(card?.name ?? item.cardId ?? 'Custom card',
            maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: card != null
            ? Text('${card!.gameId} · ${card!.setId}',
                style: Theme.of(context).textTheme.bodySmall)
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (price != null)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text('\$${(price * item.quantity).toStringAsFixed(2)}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
            Text('×${item.quantity}'),
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: () async {
                await ref.read(databaseProvider).removeWishlistItem(item.id);
                ref.invalidate(wishlistProvider);
              },
            ),
          ],
        ),
      ),
    );
  }
}
