import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../repositories/repositories.dart';
import '../services/catalog_loader.dart';
import '../services/recommendations_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

final cardRepositoryProvider =
    Provider<CardRepository>((ref) => CardRepository(ref.watch(databaseProvider)));

final catalogLoaderProvider = Provider<CatalogLoader>((ref) =>
    CatalogLoader(ref.watch(cardRepositoryProvider)));

final syncRepositoryProvider =
    Provider<SyncRepository>((ref) => SyncRepository(ref.watch(databaseProvider)));

final recommendationsServiceProvider = Provider<RecommendationsService>(
    (ref) => RecommendationsService(ref.watch(databaseProvider)));

// Currently active game filter ('pokemon', 'one-piece', 'riftbound', 'kpop', null = all)
final activeGameProvider = StateProvider<String?>((ref) => null);

final collectionProvider = StreamProvider<List<CollectionItem>>((ref) {
  return ref.watch(databaseProvider).watchCollection(gameId: ref.watch(activeGameProvider));
});

final wishlistProvider = StreamProvider<List<WishlistItem>>((ref) {
  return ref.watch(databaseProvider).watchWishlist();
});

final recommendationsProvider = FutureProvider<List<Recommendation>>((ref) async {
  return ref.watch(recommendationsServiceProvider).generate();
});
