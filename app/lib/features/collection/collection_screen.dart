import 'package:cached_network_image/cached_network_image.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database.dart' as model;
import '../../shared/providers.dart';

const _games = {
  'pokemon': 'Pokemon',
  'riftbound': 'Riftbound',
  'kpop': 'K-Pop',
};

class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(collectionProvider);
    final active = ref.watch(activeGameProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collection'),
        actions: [
          // custom photocard entry
          IconButton(
            icon: const Icon(Icons.add_photo_alternate),
            tooltip: 'Add photocard manually',
            onPressed: () => _showCustomEntryDialog(context, ref),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('All'),
                    selected: active == null,
                    onSelected: (_) =>
                        ref.read(activeGameProvider.notifier).state = null,
                  ),
                  for (final g in _games.entries)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: ChoiceChip(
                        label: Text(g.value),
                        selected: active == g.key,
                        onSelected: (_) =>
                            ref.read(activeGameProvider.notifier).state = g.key,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: items.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (data) => data.isEmpty
            ? const Center(child: Text('Nothing here yet. Scan a card!'))
            : GridView.builder(          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, mainAxisSpacing: 8, crossAxisSpacing: 8,
            childAspectRatio: 0.72,
          ),
          itemCount: data.length,
            itemBuilder: (context, i) => _CardTile(item: data[i]),
          ),
      ),
    );
  }

  void _showCustomEntryDialog(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController();
    final groupCtrl = TextEditingController();
    final memberCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add photocard'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name / Album')),
            TextField(controller: groupCtrl, decoration: const InputDecoration(labelText: 'Group')),
            TextField(controller: memberCtrl, decoration: const InputDecoration(labelText: 'Member')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              final db = ref.read(databaseProvider);
              await db.addCollectionItem(model.CollectionItemsCompanion.insert(
                cardId: const Value(null),
                gameId: const Value('kpop'),
                customName: Value(nameCtrl.text),
                customGroup: Value(groupCtrl.text),
                customMember: Value(memberCtrl.text),
                updatedAt: DateTime.now(),
              ));
              ref.invalidate(collectionProvider);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _CardTile extends ConsumerWidget {
  const _CardTile({required this.item});
  final model.CollectionItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final label = item.customName ?? item.cardId ?? '?';
    return GestureDetector(
      onLongPress: () {}, // TODO: detail/edit sheet
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: item.cardId == null
                ? const Icon(Icons.photo_album, size: 40)
                : FutureBuilder<model.Card?>(
                    future: _loadCard(ref, item.cardId!),
                    builder: (context, snap) {
                      final c = snap.data;
                      if (c?.imageUrl != null) {
                        return CachedNetworkImage(
                          imageUrl: c!.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, __) =>
                              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                          errorWidget: (_, __, ___) =>
                              const Icon(Icons.style, size: 40),
                        );
                      }
                      return const Icon(Icons.style, size: 40);
                    },
                  )),
            Padding(
              padding: const EdgeInsets.all(6),
              child: Text(label,
                  maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall),
            ),
          ],
        ),
      ),
    );
  }

  Future<model.Card?> _loadCard(WidgetRef ref, String cardId) async {
    final db = ref.read(databaseProvider);
    final rows = await (db.select(db.cards)..where((c) => c.id.equals(cardId))).get();
    return rows.isEmpty ? null : rows.first;
  }
}
