import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database.dart' as model;
import '../../shared/providers.dart';

class RecommendationsScreen extends ConsumerWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recs = ref.watch(recommendationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Recommended for you')),
      body: recs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          if (data.isEmpty) {
            return const Center(
                child: Text('Collect a few more cards first — '
                    'recommendations improve as your sets fill up.'));
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(recommendationsProvider),
            child: ListView.separated(
              itemCount: data.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final r = data[i];
                return ListTile(
                  leading: const Icon(Icons.auto_awesome),
                  title: Text(r.card.name),
                  subtitle: Text(r.reason),
                  trailing: r.card.marketPrice != null
                      ? Text('\$${r.card.marketPrice!.toStringAsFixed(2)}')
                      : Text((r.score * 100).toStringAsFixed(0)),
                  onTap: () async {
                    // quick-add to wishlist
                    final db = ref.read(databaseProvider);
                    await db.addWishlistItem(model.WishlistItemsCompanion.insert(
                      cardId: Value(r.card.id),
                      gameId: Value(r.card.gameId),
                      priority: const Value(2),
                      updatedAt: DateTime.now(),
                    ));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${r.card.name} added to wishlist')));
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
