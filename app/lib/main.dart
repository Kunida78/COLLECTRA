import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'features/catalog/catalog_screen.dart';
import 'features/wishlist/wishlist_screen.dart';
import 'features/auth/auth_repository.dart';
import 'features/auth/auth_screen.dart';
import 'features/collection/collection_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'shared/collectra_theme.dart';
import 'shared/providers.dart';
import 'shared/starfield.dart';

/// Set once Supabase is configured via .env; false = fully offline mode.
bool supabaseEnabled = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Supabase is optional: without a .env the app runs fully offline
  // (local DB only, no cloud sync).
  try {
    // on web the .env ships as a bundled asset; on desktop it sits next to the exe
        // on web: bundled asset (dotfiles are excluded from the asset manifest,
    // so the web copy is named 'env' without a leading dot)
    await dotenv.load(fileName: kIsWeb ? 'assets/env' : '.env');
    final url = dotenv.env['SUPABASE_URL'];
    final key = dotenv.env['SUPABASE_ANON_KEY'];
    if (url != null && key != null && url.isNotEmpty && key.isNotEmpty) {
      await Supabase.initialize(url: url, anonKey: key);
      supabaseEnabled = true;
    }
  } catch (_) {
    // no .env — stay offline
  }
  runApp(const ProviderScope(child: InventoryApp()));
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Collectra',
      theme: buildCollectraTheme(),
      home: const StarfieldScaffold(child: HomeGate()),
    );
  }
}

/// Catalog bootstrap, then auth gate: browse catalog anonymously;
/// sign in to use Collection/Cart with cloud sync.
class HomeGate extends ConsumerStatefulWidget {
  const HomeGate({super.key});

  @override
  ConsumerState<HomeGate> createState() => _HomeGateState();
}

class _HomeGateState extends ConsumerState<HomeGate> {
  bool _catalogReady = false;
  String _status = 'Preparing catalog…';

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      await ref.read(catalogLoaderProvider).ensureLoaded(
        onProgress: (game, done, total) =>
            setState(() => _status = 'Importing $game ($done/$total)…'),
      );
      await ref.read(syncRepositoryProvider).pushPendingWithRetry();
    } catch (_) {/* offline catalog is optional on web */}
    if (mounted) setState(() => _catalogReady = true);
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authStateProvider);
    if (!_catalogReady) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(_status, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      );
    }
    // Auth temporarily disabled for the live demo: everyone gets the full app.
    // (AuthScreen + cloud sync remain wired; re-enable by restoring the
    // auth.when(...) branch here.)
    return const HomeShell();
  }
}

/// The main app shell. (user param kept optional for when auth returns.)
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key, this.user});
  final dynamic user;

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      // pull cloud data for this account, then push pending local edits
      final sync = ref.read(syncRepositoryProvider);
      await sync.pullCloud();
      await sync.pushPendingWithRetry();
    });
  }
  static const _screens = [
    DashboardScreen(),
    CollectionScreen(),
    CatalogScreen(),
    WishlistScreen(),
  ];
  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.album), label: 'Collection'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Catalog'),
    NavigationDestination(icon: Icon(Icons.shopping_cart), label: 'Cart'),
  ];

  @override
  Widget build(BuildContext context) {
    return StarfieldScaffold(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _index == 0
          ? AppBar(
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout, size: 20),
                  tooltip: 'Sign out',
                  onPressed: () async {
                    await ref.read(authRepositoryProvider).signOut();
                    ref.invalidate(authStateProvider);
                  },
                ),
              ],
            )
          : null,
      body: _screens[_index],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          destinations: _destinations,
          onDestinationSelected: (i) => setState(() => _index = i),
        ),
      ),
    );
  }
}
