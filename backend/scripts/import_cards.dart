// Fetch + normalize card data from public APIs into data/<game>/*.json
// Run: dart run backend/scripts/import_cards.dart
import 'dart:convert';
import 'dart:io';

String normId(String game, String setSlug, String number) =>
    '$game-$setSlug-${number.padLeft(3, '0')}';

Future<void> importPokemon() async {
  final key = Platform.environment['POKEMONTCG_API_KEY'] ?? '';
  // recent Mega Evolution / Scarlet & Violet era sets
  const setIds = [
    'me6', 'me55', 'me5', 'me4', 'me3', 'me2', 'me1',
    'rsv10pt5', 'zsv10pt5', 'sv10',
  ];
  final out = <Map<String, dynamic>>[];
  final client = HttpClient();

  Future<String> fetchWithRetry(String url, {int attempts = 4}) async {
    for (var i = 1; i <= attempts; i++) {
      try {
        final req = await client.getUrl(Uri.parse(url))
          ..headers.set('X-Api-Key', key)
          ..headers.set('Accept', 'application/json');
        final res = await req.close();
        final body = await res.transform(utf8.decoder).join();
        if (res.statusCode == 200) return body;
        stdout.writeln('  HTTP ${res.statusCode} (attempt $i), retrying…');
      } catch (e) {
        stdout.writeln('  network error (attempt $i): $e');
      }
      await Future.delayed(Duration(seconds: 2 * i));
    }
    throw Exception('failed after $attempts attempts: $url');
  }

  for (final setId in setIds) {
    var page = 1;
    while (true) {
      List data;
      try {
        final body = await fetchWithRetry(
            'https://api.pokemontcg.io/v2/cards?q=set.id:$setId&pageSize=100&page=$page');
        data = jsonDecode(body)['data'] as List? ?? [];
      } catch (e) {
        stdout.writeln('  set $setId page $page failed permanently: $e');
        break;
      }
      if (data.isEmpty) break;
      for (final c in data) {
        final prices = (c['tcgplayer'] as Map?)?['prices'] as Map?;
        out.add({
          'id': normId('pokemon', setId, c['number'] ?? ''),
          'set_id': setId,
          'game_id': 'pokemon',
          'number': c['number'],
          'name': c['name'],
          'rarity': c['rarity'],
          'card_type': c['supertype'],
          'image_url': (c['images'] as Map?)?['large'],
          'market_price': prices == null || prices.isEmpty
              ? null
              : (prices.values.first as Map?)?['mid'],
          'attributes': {
            'hp': c['hp'],
            'types': c['types'],
            'stage': c['subtypes'],
          },
        });
      }
      stdout.writeln('pokemon/$setId page $page: ${out.length} cards total');
      if (data.length < 100) break;
      page++;
    }
  }
  File('data/pokemon/cards.json')
    ..createSync(recursive: true)
    ..writeAsStringSync(jsonEncode(out));
  stdout.writeln('wrote data/pokemon/cards.json (${out.length} cards)');
}

// One Piece section removed from the app (images unreachable from target network).
// Historical importer retained in git history only.
// Riftbound: TCGcsv (TCGplayer mirror) has full card lists + prices per set.
// Card singles carry rarity/number/cost in extendedData.
Future<void> importRiftbound() async {
  const cat = 'https://tcgcsv.com/tcgplayer/89';
  final client = HttpClient();
  Future<String> get(String url) => client
      .getUrl(Uri.parse(url))
      .then((r) {
        // TCGcsv blocks default Dart UA; a browser UA works
        r.headers.set('User-Agent',
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) CardVaultImporter/0.1');
        return r.close();
      })
      .then((r) => r.transform(utf8.decoder).join());

  final groups =
      ((jsonDecode(await get('$cat/groups')) as Map)['results'] as List)
          .cast<Map<String, dynamic>>();

  // main playable sets (skip bundles/promos/sealed-only extras)
  const wanted = {'OGN': 'Origins', 'OGS': 'Origins Proving Grounds',
      'SFD': 'Spiritforged', 'UNL': 'Unleashed', 'VEN': 'Vendetta',
      'RAD': 'Radiance'};
  final out = <Map<String, dynamic>>[];
  final pricesByProduct = <String, num>{};

  for (final g in groups) {
    final abbr = g['abbreviation'] as String? ?? '';
    if (!wanted.containsKey(abbr)) continue;
    final setName = wanted[abbr]!.toLowerCase().replaceAll(' ', '-');
    final gid = '${g['groupId']}';

    // prices for this group
    try {
      final pr = jsonDecode(await get('$cat/$gid/prices')) as Map;
      for (final p in (pr['results'] as List)) {
        final mid = (p['marketPrice'] ?? p['midPrice']) as num?;
        if (mid != null && mid > 0) pricesByProduct['${p['productId']}'] = mid;
      }
    } catch (_) {}

    final products =
        ((jsonDecode(await get('$cat/$gid/products')) as Map)['results'] as List)
            .cast<Map<String, dynamic>>();
    for (final p in products) {
      final ext = {for (final e in (p['extendedData'] as List? ?? []))
        e['name'] as String: e['value']};
      final number = ext['Number'] as String?;
      if (number == null) continue; // sealed products have no card number
      out.add({
        'id': normId('riftbound', setName, number.split('/').first),
        'set_id': setName,
        'game_id': 'riftbound',
        'number': number.split('/').first,
        'name': p['cleanName'],
        'rarity': ext['Rarity'],
        'card_type': ext['Card Type'] ?? ext['Type'],
        'image_url': p['imageUrl'],
        'market_price': pricesByProduct['${p['productId']}'],
        'attributes': {
          'energy_cost': ext['Energy Cost'],
          'description': ext['Description'],
          'tcgplayer_product_id': p['productId'],
        },
      });
    }
    stdout.writeln('riftbound/$setName: ${out.length} cards total');
    await Future.delayed(const Duration(milliseconds: 150)); // be polite
  }
  // source mirrors occasionally contain the exact same card twice; dedupe by id
  final seen = <String>{};
  out.removeWhere((c) => !seen.add(c['id'] as String));
  File('data/riftbound/cards.json')
    ..createSync(recursive: true)
    ..writeAsStringSync(jsonEncode(out));
  stdout.writeln('wrote data/riftbound/cards.json (${out.length} cards)');
}


Future<void> main(List<String> args) async {
  final only = args.isEmpty ? 'all' : args.first;
  if (only == 'all' || only == 'pokemon') await importPokemon();
    if (only == 'all' || only == 'riftbound') await importRiftbound();
  stdout.writeln('done — upload JSONs to Supabase "cards" table.');
}
