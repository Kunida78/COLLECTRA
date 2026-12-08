import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../shared/collectra_theme.dart';
import '../../shared/collectra_widgets.dart';
import '../../shared/providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collection = ref.watch(collectionProvider);
    final wishlist = ref.watch(wishlistProvider);

    final totalCards = collection.asData?.value.fold<int>(0, (sum, c) => sum + c.quantity) ?? 0;
    final uniqueCards = collection.asData?.value.length ?? 0;
    final wishlistCount = wishlist.asData?.value.length ?? 0;
    final collectionValue = collection.asData?.value
            .fold<double>(0, (sum, c) => sum + (c.purchasePrice ?? 0)) ?? 0;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Eyebrow('Celestial Archive'),
          const SizedBox(height: 8),
          const GradientText('Your universe of collectibles.',
              style: TextStyle(fontSize: 34)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _StatCard('Total cards', '$totalCards')),
              const SizedBox(width: 12),
              Expanded(child: _StatCard('Unique', '$uniqueCards')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _StatCard('Cart', '$wishlistCount', gold: true)),
              const SizedBox(width: 12),
              Expanded(child: _StatCard('Vault value',
                  collectionValue > 0
                      ? '\$${collectionValue.toStringAsFixed(2)}'
                      : '—', gold: true)),
            ],
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text('Set completion',
                style: Theme.of(context).textTheme.titleMedium),
          ),
          const _CompletionPlaceholder(),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.label, this.value, {this.gold = false});
  final String label;
  final String value;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (gold)
            GradientText(value, style: const TextStyle(fontSize: 26))
          else
            Text(value, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

// TODO: compute real per-set completion once catalogs are imported.
class _CompletionPlaceholder extends StatelessWidget {
  const _CompletionPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('Import a card catalog to see set completion rings.'),
      ),
    );
  }
}
