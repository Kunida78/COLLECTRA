// First-launch catalog bootstrap: import bundled card datasets into the
// local Drift database so the app works fully offline. Tracks progress in a
// shared_preferences-backed flag so we only pay the import cost once.
import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';

import '../data/database.dart';
import '../repositories/repositories.dart';

const _catalogAssets = {
  'pokemon': 'assets/catalog/pokemon.json',
  'riftbound': 'assets/catalog/riftbound.json',
};

class CatalogLoader {
  CatalogLoader(this._repo);

  final CardRepository _repo;

  /// True if the bundled catalogs have already been imported at least once.
  Future<bool> get isLoaded async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('catalog_loaded') ?? false;
  }

  /// Returns per-game card counts on a fresh import; empty map if already done.
  Future<Map<String, int>> ensureLoaded({
    void Function(String game, int done, int total)? onProgress,
  }) async {
    if (await isLoaded) return {};

    final counts = <String, int>{};
    final totalGames = _catalogAssets.length;
    var gameIndex = 0;
    for (final entry in _catalogAssets.entries) {
      final json = await rootBundle.loadString(entry.value);
      final count = await _repo.importFromJson(json);
      counts[entry.key] = count;
      gameIndex++;
      onProgress?.call(entry.key, gameIndex, totalGames);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('catalog_loaded', true);
    return counts;
  }
}
