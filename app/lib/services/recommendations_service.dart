// Recommendations: surface missing cards from your most-collected (near-complete)
// sets, weighted by wishlist priority and price ceiling.
import '../data/database.dart';

class Recommendation {
  final Card card;
  final String reason; // e.g. "Completes Base Set (96% owned)"
  final double score;
  Recommendation(this.card, this.reason, this.score);
}

class RecommendationsService {
  RecommendationsService(this._db);
  final AppDatabase _db;

  Future<List<Recommendation>> generate({
    String? gameId,
    double? maxPrice,
    int limit = 20,
  }) async {
    final ownedBySet = await _db.ownedCountsPerSet();

    // All sets represented in the local catalog.
    final allCards = await _db.searchCards('', gameId: gameId, limit: 1000000);
    final cardsBySet = <String, List<Card>>{};
    for (final c in allCards) {
      cardsBySet.putIfAbsent(c.setId, () => []).add(c);
    }

    // Wishlist for priority boost.
    final wishlist = await _db.watchWishlist().first;
    final wishlistCards = {
      for (final w in wishlist.where((w) => w.cardId != null))
        w.cardId!: w.priority,
    };

    // Owned card ids for exclusion.
    final owned =
        (await _db.watchCollection().first).map((c) => c.cardId).toSet();

    final recs = <Recommendation>[];
    for (final entry in cardsBySet.entries) {
      final total = entry.value.length;
      if (total < 10) continue; // skip trivial sets
      final ownedCount = ownedBySet[entry.key] ?? 0;
      final completion = ownedCount / total;

      // Only recommend for sets the collector is actually working on.
      if (ownedCount == 0 || completion > 0.95) continue;

      final weight = completion; // closer to complete = stronger pull
      for (final c in entry.value) {
        if (owned.contains(c.id)) continue;
        if (maxPrice != null &&
            c.marketPrice != null &&
            c.marketPrice! > maxPrice) {
          continue;
        }
        final wishPriority = wishlistCards[c.id] ?? 0;
        final score = weight * 0.6 + wishPriority * 0.3 + _rarityScore(c.rarity) * 0.1;
        recs.add(Recommendation(
          c,
          'Completes ${c.setId} (${'${(completion * 100).toStringAsFixed(0)}%'} owned)'
              + (wishPriority > 0 ? ' · on your wishlist' : ''),
          score,
        ));
      }
    }

    recs.sort((a, b) => b.score.compareTo(a.score));
    return recs.take(limit).toList();
  }

  double _rarityScore(String? rarity) {
    const tiers = {
      'common': 0.6, 'uncommon': 0.5, 'rare': 0.7,
      'double rare': 0.8, 'illustration rare': 0.8,
      'special illustration rare': 0.9, 'ultra rare': 0.9,
      'secret rare': 1.0,
    };
    return tiers[rarity?.toLowerCase()] ?? 0.5;
  }
}
