import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database.dart' as model;
import '../../shared/collectra_theme.dart';
import '../../shared/collectra_widgets.dart';
import '../../shared/providers.dart';

/// Searchable full card catalog — every card in the imported databases,
/// owned or not. Filter by game + free-text search.
class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

enum CatalogView { gallery, list }

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String _query = '';
  String? _game;
  CatalogView _view = CatalogView.list;

  static const _games = {
    'pokemon': 'Pokemon',
    'riftbound': 'Riftbound',
  };

  Future<List<model.Card>> _search() async {
    final repo = ref.read(cardRepositoryProvider);
    if (_query.length < 2) return [];
    return repo.search(_query, gameId: _game);
  }

  /// Default browse view: first N cards of the active game (or Pokemon),
  /// rendered gallery-style — the catalog is never empty on open.
  Widget _buildSuggestions() {
    const count = 60;
    return FutureBuilder<List<model.Card>>(
      future: ref
          .read(cardRepositoryProvider)
          .search('', gameId: _game, limit: count),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final cards = snap.data ?? [];
        if (cards.isEmpty) {
          return const Center(child: Text('Catalog not imported yet.'));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Eyebrow('Browse · ${_game == null ? 'all games' : _games[_game]}'),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.72,
                ),
                itemCount: cards.length,
                itemBuilder: (context, i) => _GalleryTile(card: cards[i], rank: i),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Catalog')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search by name… (min 2 chars)',
                border: OutlineInputBorder(),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SegmentedButton<CatalogView>(
                    segments: const [
                      ButtonSegment(
                          value: CatalogView.list,
                          icon: Icon(Icons.view_list),
                          label: Text('List')),
                      ButtonSegment(
                          value: CatalogView.gallery,
                          icon: Icon(Icons.grid_view),
                          label: Text('Gallery')),
                    ],
                    selected: {_view},
                    onSelectionChanged: (v) => setState(() => _view = v.first),
                  ),
                  const SizedBox(width: 12),
                  ChoiceChip(
                    label: const Text('All games'),
                    selected: _game == null,
                    onSelected: (_) => setState(() => _game = null),
                  ),
                  for (final g in _games.entries)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: ChoiceChip(
                        label: Text(g.value),
                        selected: _game == g.key,
                        onSelected: (_) => setState(() => _game = g.key),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: _query.length < 2
                ? _buildSuggestions()
                : FutureBuilder<List<model.Card>>(
                    future: _search(),
                    builder: (context, snap) {
                      if (snap.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final hits = snap.data ?? [];
                      if (hits.isEmpty) {
                        return const Center(child: Text('No cards match.'));
                      }
                      // suggestions fall through to the same renderers below
                      if (_view == CatalogView.gallery) {
                        return GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 0.75,
                          ),
                          itemCount: hits.length,
                          itemBuilder: (context, i) =>
                              _GalleryTile(card: hits[i], rank: i),
                        );
                      }
                      return ListView.builder(
                        itemCount: hits.length,
                        itemBuilder: (context, i) {
                          final c = hits[i];
                          return ListTile(
                            leading: c.imageUrl != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.network(c.imageUrl!,
                                        width: 42, height: 58,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.style)),
                                  )
                                : const Icon(Icons.style),
                            title: Text(c.name),
                            subtitle: Text(
                                '${c.gameId} · ${c.setId} · #${c.number}'),
                            trailing: c.marketPrice != null
                                ? Text('\$${c.marketPrice!.toStringAsFixed(2)}')
                                : c.rarity != null
                                    ? Text(c.rarity!,
                                        style: Theme.of(context)
                                            .textTheme.labelSmall)
                                    : null,
                            onTap: () => showAddSheet(context, ref, c),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

void showAddSheet(BuildContext context, WidgetRef ref, model.Card c) {
  showModalBottomSheet(
    context: context,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(c.name, style: Theme.of(ctx).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('${c.gameId} - ${c.setId} - #${c.number}${c.rarity != null ? ' - ${c.rarity}' : ''}',
              style: Theme.of(ctx).textTheme.bodySmall),
          const SizedBox(height: 20),
          FilledButton.icon(
            icon: const Icon(Icons.album),
            label: const Text('Add to collection'),
            onPressed: () async {
              final db = ref.read(databaseProvider);
              await db.addCollectionItem(model.CollectionItemsCompanion.insert(
                cardId: Value(c.id),
                gameId: Value(c.gameId),
                updatedAt: DateTime.now(),
              ));
              ref.invalidate(collectionProvider);
              if (ctx.mounted) Navigator.pop(ctx);
            },
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.favorite_border),
            label: const Text('Add to wishlist'),
            onPressed: () async {
              final db = ref.read(databaseProvider);
              await db.addWishlistItem(model.WishlistItemsCompanion.insert(
                cardId: Value(c.id),
                gameId: Value(c.gameId),
                updatedAt: DateTime.now(),
              ));
              ref.invalidate(wishlistProvider);
              if (ctx.mounted) Navigator.pop(ctx);
            },
          ),
        ],
      ),
    ),
  );
}

/// Missing cards: cards from sets the user is collecting that they don't own,
/// computed from the recommendations engine but displayed as a checklist.
class MissingCardsScreen extends ConsumerWidget {
  const MissingCardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recs = ref.watch(recommendationsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Missing / Recommended')),
      body: recs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) {
          if (data.isEmpty) {
            return const Center(
                child: Text('Nothing missing — either your sets are complete '
                    'or you haven\'t collected enough yet.'));
          }
          // group by set
          final bySet = <String, List<dynamic>>{};
          for (final r in data) {
            bySet.putIfAbsent(r.card.setId, () => []).add(r);
          }
          return ListView(
            padding: const EdgeInsets.all(12),
            children: [
              for (final entry in bySet.entries)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(entry.key,
                                  style: Theme.of(context).textTheme.titleMedium),
                            ),
                            Text('${entry.value.length} needed',
                                style: Theme.of(context).textTheme.labelSmall),
                          ],
                        ),
                        const SizedBox(height: 8),
                        for (final r in entry.value)
                          ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.radio_button_unchecked),
                            title: Text(r.card.name),
                            subtitle: Text(r.reason,
                                style: Theme.of(context).textTheme.bodySmall),
                            trailing: r.card.marketPrice != null
                                ? Text(
                                    '\$${r.card.marketPrice!.toStringAsFixed(2)}')
                                : null,
                            onTap: () async {
                              final db = ref.read(databaseProvider);
                              await db.addWishlistItem(
                                  model.WishlistItemsCompanion.insert(
                                cardId: Value(r.card.id),
                                gameId: Value(r.card.gameId),
                                priority: const Value(2),
                                updatedAt: DateTime.now(),
                              ));
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            '${r.card.name} added to wishlist')));
                              }
                            },
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Gallery-style tile: big image, name overlay, opens the same add-sheet.
class _GalleryTile extends ConsumerWidget {
  const _GalleryTile({required this.card, required this.rank});
  final model.Card card;
  final int rank;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => showAddSheet(context, ref, card),
      child: HoloCard(
        name: card.name,
        setId: card.setId,
        rarity: card.rarity ?? '',
        imageUrl: card.imageUrl,
      ),
    );
  }
}
